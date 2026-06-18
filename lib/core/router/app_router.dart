import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:petfinder/core/extensions/context_extensions.dart';
import 'package:petfinder/core/router/app_routes.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, _) => Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(context.spacing.s24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.pets, size: 64, color: context.colors.primary),
                SizedBox(height: context.spacing.s16),
                Text(
                  'Petfinder',
                  style: context.textStyles.headlineMedium?.copyWith(
                    color: context.colors.onSurface,
                  ),
                ),
                SizedBox(height: context.spacing.s8),
                Text(
                  'Encontre seu par',
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ],
);
