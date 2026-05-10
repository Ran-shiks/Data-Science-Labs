package MinimumApp;

import java.io.IOException;
import java.util.StringTokenizer;

import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.LongWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Mapper;

public class MinimumMap extends Mapper<LongWritable,Text, Text, IntWritable> {
	 
	public void map (LongWritable key, Text value, Context c ) throws IOException, InterruptedException{
		 String line = value.toString();
		 StringTokenizer st = new StringTokenizer(line);
		 while (st.hasMoreTokens()){
			 Text mese = new Text(st.nextToken());
			 Text sito = new Text(st.nextToken());
			 
			 Text sito1 = new Text("sito");
			 int visite = Integer.parseInt(st.nextToken().toString());
			 
			 
			 c.write(sito1,new IntWritable(visite));
			 
		 }
	 }


}
