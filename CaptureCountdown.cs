using System;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;

namespace SnipCanvas;

/// <summary>Shows a small, non-activating countdown before a delayed screenshot.</summary>
internal static class CaptureCountdown
{
    internal static async Task WaitAsync(int seconds, CancellationToken cancellationToken)
    {
        if (seconds <= 0) return;

        var number = new TextBlock
        {
            Text = seconds.ToString(),
            FontSize = 42,
            FontWeight = FontWeights.SemiBold,
            Foreground = Brushes.White,
            HorizontalAlignment = HorizontalAlignment.Center,
            TextAlignment = TextAlignment.Center
        };
        System.Windows.Automation.AutomationProperties.SetName(number, $"Capture in {seconds} seconds");
        System.Windows.Automation.AutomationProperties.SetLiveSetting(number, System.Windows.Automation.AutomationLiveSetting.Polite);
        var caption = new TextBlock
        {
            Text = "Get ready to capture",
            FontSize = 12,
            Foreground = new SolidColorBrush(Color.FromRgb(218, 228, 245)),
            HorizontalAlignment = HorizontalAlignment.Center,
            Margin = new Thickness(0, 4, 0, 0)
        };
        var panel = new StackPanel
        {
            HorizontalAlignment = HorizontalAlignment.Center,
            VerticalAlignment = VerticalAlignment.Center
        };
        panel.Children.Add(number);
        panel.Children.Add(caption);

        var window = new Window
        {
            Width = 220,
            Height = 142,
            WindowStyle = WindowStyle.None,
            ResizeMode = ResizeMode.NoResize,
            AllowsTransparency = true,
            Background = Brushes.Transparent,
            ShowInTaskbar = false,
            ShowActivated = false,
            Topmost = true,
            WindowStartupLocation = WindowStartupLocation.CenterScreen,
            Content = new Border
            {
                CornerRadius = new CornerRadius(18),
                Background = new SolidColorBrush(Color.FromRgb(17, 35, 59)),
                BorderBrush = new SolidColorBrush(Color.FromRgb(60, 153, 255)),
                BorderThickness = new Thickness(1),
                Padding = new Thickness(18),
                Child = panel
            }
        };

        System.Windows.Automation.AutomationProperties.SetName(window, "QuickShots capture countdown");
        window.Show();
        try
        {
            for (int remaining = seconds; remaining > 0; remaining--)
            {
                cancellationToken.ThrowIfCancellationRequested();
                number.Text = remaining.ToString();
                System.Windows.Automation.AutomationProperties.SetName(number, $"Capture in {remaining} seconds");
                await Task.Delay(TimeSpan.FromSeconds(1), cancellationToken);
            }
        }
        finally
        {
            window.Close();
        }
    }
}
