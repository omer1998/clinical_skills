import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/clinical_models.dart';
import '../../services/browser_file_service.dart';
import '../../services/supabase_staff_service.dart';
import '../common/form_fields.dart';
import 'editor_helpers.dart';
import 'string_list_editor.dart';
import 'svg_preview.dart';

/// Reusable CRUD editor for `List<ClinicalMedia>` shared by StepEditor and
/// SignEditor. Supports browse upload, drag-and-drop, and Ctrl+V image paste.
class MediaListEditor extends StatefulComponent {
  const MediaListEditor({
    super.key,
    required this.ownerId,
    required this.folder,
    required this.items,
    required this.onChanged,
    required this.onStatus,
  });

  final String ownerId;
  final String folder;
  final List<ClinicalMedia> items;
  final VoidCallback onChanged;
  final void Function(String message) onStatus;

  @override
  State<MediaListEditor> createState() => _MediaListEditorState();
}

class _MediaListEditorState extends State<MediaListEditor> {
  final _service = SupabaseStaffService.instance;
  bool _uploading = false;
  bool _isDragging = false;
  String? _deletingMediaId;

  Future<void> _deleteMedia(int idx) async {
    final media = component.items[idx];
    if (_deletingMediaId != null) return;

    final isStorageFile = _service.extractStoragePath(media.remoteUrl) != null;
    setState(() => _deletingMediaId = media.id);
    final error = await _service.deleteMediaItems([media]);
    if (!mounted) return;
    setState(() => _deletingMediaId = null);

    if (error != null) {
      component.onStatus(error);
      return;
    }

    component.items.removeAt(idx);
    component.onStatus(
      isStorageFile
          ? 'Deleted "${media.title}" from Supabase Storage.'
          : 'Removed "${media.title}".',
    );
    component.onChanged();
  }

  Future<void> _uploadFromPicker() async {
    final picked = await BrowserFileService.pickMediaFile();
    if (picked != null) await _uploadPickedFile(picked);
  }

  Future<void> _uploadPickedFile(PickedFile picked) async {
    setState(() => _uploading = true);
    final result = await _service.uploadMedia(
      folder: component.folder,
      fileName: picked.name,
      bytes: picked.bytes,
    );
    if (!mounted) return;
    setState(() => _uploading = false);

    if (result.error != null) {
      component.onStatus(result.error!);
      return;
    }

    component.items.add(
      ClinicalMedia(
        id: '${component.ownerId}.media.${DateTime.now().millisecondsSinceEpoch}',
        type: picked.isVideo ? 'video' : 'illustration',
        title: picked.name.replaceAll(RegExp(r'\.[^.]+$'), ''),
        caption: '',
        remoteUrl: result.url,
        isPlaceholder: false,
      ),
    );
    component.onStatus('Uploaded ${picked.name} to Supabase Storage.');
    component.onChanged();
  }

  void _addManual(String type, {String? defaultTitle}) {
    final isGuide = type == 'interactiveGuide';
    component.items.add(
      ClinicalMedia(
        id: '${component.ownerId}.media.${DateTime.now().millisecondsSinceEpoch}',
        type: type,
        title: defaultTitle ??
            (isGuide ? 'Interactive visual guide' : 'New $type'),
        caption: '',
        isPlaceholder: !isGuide && type != 'video',
      ),
    );
    component.onChanged();
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'editor-section', [
      div(classes: 'editor-section-head', [
        label(classes: 'field-label', [
          .text('Visual media (${component.items.length})'),
        ]),
        div(classes: 'row-actions', [
          button(
            classes: 'btn btn-teal btn-sm',
            disabled: _uploading,
            onClick: _uploadFromPicker,
            [.text(_uploading ? 'Uploading...' : '↑ Browse image / MP4')],
          ),
          button(
            classes: 'btn btn-sm',
            onClick: () =>
                _addManual('video', defaultTitle: 'Video demonstration'),
            [.text('+ YouTube / Video URL')],
          ),
          button(
            classes: 'btn btn-sm',
            onClick: () => _addManual('illustration'),
            [.text('+ Image URL / Asset')],
          ),
          button(
            classes: 'btn btn-sm',
            onClick: () => _addManual('interactiveGuide'),
            [.text('+ Guide slides')],
          ),
        ]),
      ]),
      _buildDropPasteZone(),
      if (component.items.isEmpty)
        p(classes: 'muted', [
          .text('No media attached yet.'),
        ])
      else
        for (final (idx, media) in component.items.indexed)
          _buildMediaCard(idx, media),
    ]);
  }

  Component _buildDropPasteZone() {
    return div(
      classes: _isDragging ? 'media-dropzone is-dragging' : 'media-dropzone',
      attributes: {'tabindex': '0'},
      events: {
        'dragover': (event) {
          event.preventDefault();
          if (!_isDragging) setState(() => _isDragging = true);
        },
        'dragleave': (_) {
          if (_isDragging) setState(() => _isDragging = false);
        },
        'drop': (event) async {
          if (_isDragging) setState(() => _isDragging = false);
          final picked = await BrowserFileService.extractDroppedFile(event);
          if (picked == null) {
            component.onStatus(
              'Unsupported file. Drop an image (PNG/JPG/WebP) or MP4 video.',
            );
            return;
          }
          await _uploadPickedFile(picked);
        },
        'paste': (event) async {
          final picked = await BrowserFileService.extractPastedImage(event);
          if (picked != null) {
            await _uploadPickedFile(picked);
          }
        },
      },
      [
        strong([
          .text(
            _uploading
                ? 'Uploading media...'
                : (_isDragging
                    ? 'Drop file to upload'
                    : 'Drop image / MP4 here, or click here & press Ctrl+V to paste'),
          ),
        ]),
        div(classes: 'muted', [
          .text('Supports SVG, PNG, JPG, WebP, screenshots, and MP4 videos'),
        ]),
      ],
    );
  }

  bool _isSvgUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    final uri = Uri.tryParse(url);
    return (uri?.path ?? url).toLowerCase().endsWith('.svg');
  }

  Component _buildMediaCard(int idx, ClinicalMedia media) {
    final previewUrl = media.remoteUrl;
    final hasPreview = previewUrl != null && previewUrl.isNotEmpty;
    final youtubeId = extractYouTubeVideoId(previewUrl);
    final isSvg = _isSvgUrl(previewUrl);

    return div(classes: 'nested-card', [
      div(classes: 'editor-section-head', [
        div(classes: 'row-actions', [
          span(classes: 'chip chip-teal', [.text(media.type)]),
          if (youtubeId != null)
            span(classes: 'chip chip-green', [.text('YouTube')]),
          if (isSvg) span(classes: 'chip chip-green', [.text('SVG')]),
        ]),
        reorderActions(
          index: idx,
          count: component.items.length,
          deleteLabel: _deletingMediaId == media.id ? 'Deleting...' : 'Delete',
          onMoveUp: () {
            moveListItem(component.items, idx, idx - 1);
            component.onChanged();
          },
          onMoveDown: () {
            moveListItem(component.items, idx, idx + 1);
            component.onChanged();
          },
          onDelete: () => _deleteMedia(idx),
        ),
      ]),
      if (youtubeId != null)
        iframe(
          classes: 'media-embed',
          src: youtubeEmbedUrl(youtubeId),
          attributes: {
            'allow':
                'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; fullscreen',
            'allowfullscreen': 'true',
          },
          [],
        )
      else if (hasPreview && isSvg)
        SvgPreview(url: previewUrl, alt: media.title)
      else if (hasPreview && media.type != 'video')
        img(classes: 'media-thumb', src: previewUrl, alt: media.title)
      else if (hasPreview && media.type == 'video')
        video(classes: 'media-thumb', src: previewUrl, controls: true, []),
      div(classes: 'form-grid-2', [
        selectField(
          labelText: 'Media type',
          value: media.type,
          options: [for (final opt in mediaTypeOptions) (value: opt, label: opt)],
          onChanged: (val) {
            media.type = val;
            component.onChanged();
          },
        ),
        textField(
          labelText: 'Title',
          value: media.title,
          onChanged: (val) {
            media.title = val;
            component.onChanged();
          },
        ),
      ]),
      textField(
        labelText: 'Caption',
        value: media.caption,
        onChanged: (val) {
          media.caption = val;
          component.onChanged();
        },
      ),
      if (media.type != 'interactiveGuide')
        div(classes: 'form-grid-2', [
          textField(
            labelText: 'Remote URL (Supabase Storage or YouTube link)',
            value: media.remoteUrl ?? '',
            placeholder: 'https://youtu.be/... or https://...',
            onChanged: (val) {
              media.remoteUrl = nullIfEmpty(val);
              if (media.remoteUrl != null) {
                media.isPlaceholder = false;
                if (extractYouTubeVideoId(media.remoteUrl) != null) {
                  media.type = 'video';
                }
              }
              component.onChanged();
            },
          ),
          textField(
            labelText: 'Bundled asset path (optional)',
            value: media.assetPath ?? '',
            placeholder: 'assets/media/...',
            onChanged: (val) {
              media.assetPath = nullIfEmpty(val);
              if (media.assetPath != null) media.isPlaceholder = false;
              component.onChanged();
            },
          ),
        ]),
      checkboxField(
        labelText: 'Mark as placeholder (shows pending media notice in app)',
        checked: media.isPlaceholder,
        onChanged: (checked) {
          media.isPlaceholder = checked;
          component.onChanged();
        },
      ),
      if (media.type == 'interactiveGuide')
        StringListEditor(
          title: 'Guide slide steps',
          items: media.guideSteps,
          placeholder: 'Add a step-by-step visual cue slide...',
          numbered: true,
          multiline: true,
          onChanged: component.onChanged,
        ),
    ]);
  }
}
