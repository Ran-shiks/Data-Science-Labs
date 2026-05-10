package MinimumApp;

import java.io.IOException;

import org.apache.hadoop.io.FloatWritable;
import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Reducer;

public class MinimumReduce extends Reducer<Text, IntWritable, Text, IntWritable>{
	
	public void reduce (Text key, Iterable<IntWritable> vlist, Context c )throws IOException, InterruptedException{
		int visit = Integer.MAX_VALUE;
		
		
		for (IntWritable value : vlist){
			visit = Math.min(visit, value.get());
					
		}
		c.write(new Text(key), new IntWritable(visit));
	}

}