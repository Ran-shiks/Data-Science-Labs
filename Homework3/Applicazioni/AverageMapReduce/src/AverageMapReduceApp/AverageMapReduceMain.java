package AverageMapReduceApp;

import org.apache.hadoop.fs.Path;
import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Job;
import org.apache.hadoop.mapreduce.lib.input.FileInputFormat;
import org.apache.hadoop.mapreduce.lib.output.FileOutputFormat;

public class AverageMapReduceMain {

	public static void main(String[] args) throws Exception{
		// TODO Auto-generated method stub
		Job job = Job.getInstance();
		job.setJarByClass(AverageMapReduceApp.AverageMapReduceMain.class);
		job.setJobName("primo job in hadoop");
		
		FileInputFormat.addInputPath(job, new Path(args[0]));
		FileOutputFormat.setOutputPath(job, new Path(args[1]));
		
		job.setMapperClass(AverageMapReduceApp.AverageMap.class);
		job.setReducerClass(AverageMapReduceApp.AverageReduce.class);
		
		job.setNumReduceTasks(2);
		
		job.setOutputKeyClass(Text.class);
		job.setOutputValueClass(IntWritable.class);
		System.exit(job.waitForCompletion(true) ? 0 : 1 );
		
	}

}
