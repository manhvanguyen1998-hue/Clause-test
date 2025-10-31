import 'package:flutter/material.dart';
import 'theme/ad_theme.dart';
import 'components/components.dart';

class ComponentsPreview extends StatelessWidget {
  const ComponentsPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ant Design Components Preview'),
        backgroundColor: AdTheme.of(context).colors.surface,
        elevation: 0,
      ),
      backgroundColor: AdTheme.of(context).colors.grayPalette[2],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSection(
              context,
              title: 'Buttons',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      AdButton(
                        type: AdButtonType.primary,
                        onPressed: () {},
                        child: const Text('Primary'),
                      ),
                      AdButton(
                        type: AdButtonType.defaultType,
                        onPressed: () {},
                        child: const Text('Default'),
                      ),
                      AdButton(
                        type: AdButtonType.link,
                        onPressed: () {},
                        child: const Text('Link'),
                      ),
                      AdButton(
                        type: AdButtonType.text,
                        onPressed: () {},
                        child: const Text('Text'),
                      ),
                      AdButton(
                        type: AdButtonType.primary,
                        onPressed: null,
                        child: const Text('Disabled'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      AdButton(
                        type: AdButtonType.primary,
                        size: AdButtonSize.small,
                        onPressed: () {},
                        child: const Text('Small'),
                      ),
                      AdButton(
                        type: AdButtonType.primary,
                        size: AdButtonSize.medium,
                        onPressed: () {},
                        child: const Text('Medium'),
                      ),
                      AdButton(
                        type: AdButtonType.primary,
                        size: AdButtonSize.large,
                        onPressed: () {},
                        child: const Text('Large'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AdButton(
                    type: AdButtonType.primary,
                    block: true,
                    onPressed: () {},
                    child: const Text('Block Button'),
                  ),
                  const SizedBox(height: 16),
                  AdButton(
                    type: AdButtonType.primary,
                    onPressed: () {},
                    icon: const Icon(Icons.download, size: 16),
                    child: const Text('With Icon'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Tags',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  const AdTag(label: 'Default', status: AdTagStatus.defaultStatus),
                  const AdTag(label: 'Success', status: AdTagStatus.success),
                  const AdTag(label: 'Warning', status: AdTagStatus.warning),
                  const AdTag(label: 'Error', status: AdTagStatus.error),
                  AdTag(
                    label: 'Custom Color',
                    color: const Color(0xFF722ED1),
                  ),
                  const AdTag(
                    label: 'With Icon',
                    status: AdTagStatus.success,
                    icon: Icon(Icons.check_circle, size: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Cards',
              child: Column(
                children: [
                  AdCard(
                    title: 'Card Title',
                    extra: AdButton(
                      type: AdButtonType.link,
                      size: AdButtonSize.small,
                      onPressed: () {},
                      child: const Text('More'),
                    ),
                    child: const Text(
                      'This is a card with a title and extra action. Card content goes here.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 12),
                  AdCard(
                    child: const Text(
                      'Simple card without title',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Avatars',
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  const AdAvatar(size: 40, initials: 'AD'),
                  AdAvatar(
                    size: 40,
                    backgroundColor: AdTheme.of(context).colors.successPalette[2],
                    foregroundColor: AdTheme.of(context).colors.successPalette[8],
                    initials: 'JD',
                  ),
                  AdAvatar(
                    size: 40,
                    backgroundColor: AdTheme.of(context).colors.errorPalette[2],
                    foregroundColor: AdTheme.of(context).colors.errorPalette[8],
                    initials: 'SM',
                  ),
                  const AdAvatar(size: 32, initials: 'U'),
                  const AdAvatar(size: 64, initials: 'LG'),
                  const AdAvatar(
                    size: 40,
                    child: Icon(Icons.person, size: 24),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Badges',
              child: Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [
                  AdBadge(
                    count: 5,
                    child: const Icon(Icons.mail, size: 24),
                  ),
                  AdBadge(
                    count: 99,
                    child: const Icon(Icons.notifications, size: 24),
                  ),
                  AdBadge(
                    count: 150,
                    max: 99,
                    child: const Icon(Icons.message, size: 24),
                  ),
                  AdBadge(
                    showDot: true,
                    child: const Icon(Icons.settings, size: 24),
                  ),
                  AdBadge(
                    count: 0,
                    child: const Icon(Icons.shopping_cart, size: 24),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Inputs',
              child: Column(
                children: [
                  AdInput(
                    hintText: 'Basic input',
                  ),
                  const SizedBox(height: 12),
                  AdInput(
                    hintText: 'With prefix icon',
                    prefix: const Icon(Icons.search, size: 18),
                  ),
                  const SizedBox(height: 12),
                  AdInput(
                    hintText: 'With suffix icon',
                    suffix: const Icon(Icons.clear, size: 18),
                  ),
                  const SizedBox(height: 12),
                  AdInput(
                    hintText: 'Small input',
                    size: AdInputSize.small,
                  ),
                  const SizedBox(height: 12),
                  AdInput(
                    hintText: 'Large input',
                    size: AdInputSize.large,
                  ),
                  const SizedBox(height: 12),
                  AdInput(
                    hintText: 'Disabled input',
                    enabled: false,
                  ),
                  const SizedBox(height: 12),
                  AdInput(
                    hintText: 'Password input',
                    obscureText: true,
                    suffix: const Icon(Icons.visibility_off, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Combined Examples',
              child: Column(
                children: [
                  AdCard(
                    title: 'User Profile',
                    child: Row(
                      children: [
                        const AdAvatar(size: 48, initials: 'JD'),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    'John Doe',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  AdBadge(
                                    showDot: true,
                                    child: const SizedBox.shrink(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 4,
                                children: [
                                  const AdTag(label: 'Developer', status: AdTagStatus.defaultStatus),
                                  const AdTag(label: 'Active', status: AdTagStatus.success),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  AdCard(
                    title: 'Actions',
                    child: Column(
                      children: [
                        AdInput(
                          hintText: 'Search...',
                          prefix: const Icon(Icons.search, size: 18),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: AdButton(
                                type: AdButtonType.defaultType,
                                onPressed: () {},
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AdButton(
                                type: AdButtonType.primary,
                                onPressed: () {},
                                child: const Text('Submit'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, {required String title, required Widget child}) {
    final colors = AdTheme.of(context).colors;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: colors.text,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

