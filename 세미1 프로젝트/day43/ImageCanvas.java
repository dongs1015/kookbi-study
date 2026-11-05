package movie;

import java.awt.*;
import java.net.URL;

public class ImageCanvas extends Canvas {

    private Image img;

    public ImageCanvas(String resourcePath) {
        URL url = getClass().getResource(resourcePath);
        if (url != null) {
            img = Toolkit.getDefaultToolkit().getImage(url);
        } else {
            System.out.println("이미지를 찾을 수 없음: " + resourcePath);
        }
    }

    @Override
    public void paint(Graphics g) {
        if (img != null) {
            g.drawImage(img, 0, 0, getWidth(), getHeight(), this);
        }
    }
}