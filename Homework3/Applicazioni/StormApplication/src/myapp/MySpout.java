package myapp;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.Socket;
import java.util.Map;

import org.apache.storm.spout.SpoutOutputCollector;
import org.apache.storm.task.TopologyContext;
import org.apache.storm.topology.OutputFieldsDeclarer;
import org.apache.storm.topology.base.BaseRichSpout;
import org.apache.storm.tuple.Values;

public class MySpout extends BaseRichSpout{
	
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private SpoutOutputCollector collector;
	private int count = 0;
	private BufferedReader b;

	@Override
	public void nextTuple() {
		// TODO Auto-generated method stub
		
		int i = ((int)(Math.random()*100))%3;
		
		
		
		String s = null;
		try {
			s = b.readLine();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
				
		collector.emit(new Values(System.currentTimeMillis(),count,s));
		count = count +1;
		
	}

	@Override
	public void open(Map arg0, TopologyContext arg1, SpoutOutputCollector arg2) {
		// TODO Auto-generated method stub
		
		
			Socket s;
			try {
				s = new Socket("127.0.0.1",7777);
				new BufferedReader(new InputStreamReader(s.getInputStream()));
				
				
			} catch (IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

		
		
	}

	@Override
	public void declareOutputFields(OutputFieldsDeclarer arg0) {
		// TODO Auto-generated method stub
		arg0.declare(new Fields("time", "key", "body"));
	}

}
