using Godot;

namespace VibeGame.Effects;

[Tool]
public partial class VaporEmitter : Node3D
{
    private GpuParticles3D _exhaleEmitter;
    private bool _emitting;

    [Export]
    public bool Emitting
    {
        get => _emitting;
        set
        {
            _emitting = value;
            ApplyEmissionState();
        }
    }

    public override void _Ready()
    {
        _exhaleEmitter = GetNode<GpuParticles3D>("ExhaleEmitter");
        ApplyEmissionState();
    }

    private void ApplyEmissionState()
    {
        if (!IsInstanceValid(_exhaleEmitter))
        {
            return;
        }

        _exhaleEmitter.Emitting = _emitting;
    }
}
