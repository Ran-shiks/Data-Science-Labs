package firsthadoopapp;

import java.io.IOException;

import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Reducer;

public class WordReduce extends Reducer<Text, IntWritable, Text, IntWritable>{
	
	public void reduce (Text key, Iterable<IntWritable> vlist, Context c )throws IOException, InterruptedException{
		int count = 0;
		
		for (IntWritable value : vlist){
			count = count + value.get();
			
			c.write(new Text(key), new IntWritable(count));
			
		}
	}

}
