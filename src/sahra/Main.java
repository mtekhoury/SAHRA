package sahra;

import javax.swing.SwingUtilities;

import sahra.ui.MainFrame;


public class Main {

    public static void main(String[] args) {
        MainFrame.installTheme();   
        SwingUtilities.invokeLater(() -> {
            MainFrame frame = new MainFrame();
            frame.setVisible(true);
            
            frame.setAlwaysOnTop(true);
            frame.toFront();
            frame.requestFocus();
            frame.setAlwaysOnTop(false);
        });
    }
}
