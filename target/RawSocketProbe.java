import java.net.*;
import java.io.*;
public class RawSocketProbe {
  public static void main(String[] args) throws Exception {
    Socket s = new Socket();
    s.connect(new InetSocketAddress("192.168.13.130", 3306), 5000);
    s.setSoTimeout(5000);
    InputStream in = s.getInputStream();
    byte[] buf = new byte[64];
    int n = in.read(buf);
    System.out.println("READ=" + n);
    if (n > 0) {
      StringBuilder sb = new StringBuilder();
      for (int i = 0; i < n; i++) {
        if (i > 0) sb.append(' ');
        sb.append(String.format("%02X", buf[i]));
      }
      System.out.println(sb);
    }
    s.close();
  }
}
