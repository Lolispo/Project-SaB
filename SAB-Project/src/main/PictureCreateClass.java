package main;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.*;
import javax.imageio.ImageIO;
import javax.swing.*;

public class PictureCreateClass extends JComponent{

	private static final long serialVersionUID = 1L; //Warning fix
	private BufferedImage image;
	private String URL;
	private int X;
	private int Y;

	public PictureCreateClass(String URL, int x, int y) {

		this.URL = URL;
		X = x;
		Y = y;
		//System.out.println(System.getProperty("user.dir"));

		try {                
			// Works both locally (desktop) and in-browser via CheerpJ, which mounts the
			// web root at /app/. Try the plain path first, then fall back to /app/.
			File imgFile = new File(URL);
			if (!imgFile.exists()) imgFile = new File("/app/" + URL);
			image = ImageIO.read(imgFile);
		} catch(FileNotFoundException e){
			JOptionPane.showMessageDialog(new JFrame(), "File not found");
			e.printStackTrace();
		}
		catch (IOException e) {
			JOptionPane.showMessageDialog(new JFrame(), "Error: " + e + "\nReading " + URL);
			e.printStackTrace();
		}
	}

	@Override
	protected void paintComponent(Graphics g) {
		super.paintComponent(g);
		g.drawImage(image, X, Y, this);
	}

	public BufferedImage getImage(){
		return image;
	}

	public String getURL(){
		return URL;
	}

}
