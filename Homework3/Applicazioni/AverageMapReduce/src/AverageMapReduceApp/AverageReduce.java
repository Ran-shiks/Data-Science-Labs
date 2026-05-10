package AverageMapReduceApp;

import java.io.IOException;

import org.apache.hadoop.io.FloatWritable;
import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Reducer;
import org.apache.hadoop.mapreduce.Reducer.Context;

public class AverageReduce extends Reducer<Text, IntWritable, Text, FloatWritable>{
	
	public void reduce (Text key, Iterable<IntWritable> vlist, Context c )throws IOException, InterruptedException{
		int visit = 0;
		int denominatore = 0;
		float average = 0;
		
		
		for (IntWritable value : vlist){
			visit = visit + value.get();
			denominatore++;
					
		}
		average = visit/denominatore;
		
		c.write(new Text(key), new FloatWritable(average));
	}

}
