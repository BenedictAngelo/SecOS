{lazyvim, ...}: {
  programs.lazyvim = {
    plugins = {
      smear-cursor = ''
        return {
          {
            "sphamba/smear-cursor.nvim",
            opts = {
              -- Follow the cursor across lines.
              smear_between_neighbor_lines = true,

              -- Make the head snap quickly while leaving a short tail.
              stiffness = 0.9,
              trailing_stiffness = 0.65,
              damping = 0.9,

              -- Keep the smear short and responsive.
              distance_stop_animating = 0.5,
              max_length = 18,

              -- Better blending / less blocky rendering.
              legacy_computing_symbols_support = true,
              use_diagonal_blocks = true,

              -- Particle / paintbrush effect.
              particles_enabled = true,
              particles_per_second = 70,
              particles_per_length = 1.5,
              particle_max_lifetime = 180,

              -- Keep particles concentrated around the cursor path.
              particle_spread = 0.25,
              particle_max_initial_velocity = 5,
              particle_velocity_from_cursor = 0.2,
              particle_random_velocity = 25,
              particle_damping = 0.35,
              particle_gravity = 0,

              -- Don't generate particles for tiny movements.
              min_distance_emit_particles = 1.5,

              -- Keep particles behind the actual cursor.
              particles_over_text = false,
              never_draw_over_target = true,
            },
          },
        }
      '';
    };
  };
}
