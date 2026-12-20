package net.minetide.shop;
import java.util.*;
import java.io.*;
/** Cost-to-go fields for each endpoint in each legal A/C and B/N state. One lookup per mob, no per-mob A*. */
final class FungusRoutes {
    static final int W=160;
    static int at(int x,int z){return x+W*z;}
    static final int[] START={at(35,60),at(125,60),at(80,127),at(80,127)};
    static final int[] END={START[1],START[0],at(54,101),at(106,101)};
    static final int[] DX={1,0,-1,0,1,1,-1,-1}, DZ={0,1,0,-1,-1,1,1,-1};
    final int[][] next=new int[END.length][];
    final byte[] cost;
    record Node(int p,int d){}
    FungusRoutes(byte[] floor,int mode) {
        cost=floor.clone();
        int ac=mode%3, north=mode/3;
        for(int u=-2;u<=2;u++){
            cost[(north&1)==0?at(59,22+u):at(61,46+u)]=0;
            cost[(north&2)==0?at(101,22+u):at(99,46+u)]=0;
            if(ac!=1)cost[at(56,80+u)]=0;
            if(ac!=2)cost[at(104,80+u)]=0;
            if(ac==1)cost[at(40+u,113)]=0;
            if(ac==2)cost[at(120+u,113)]=0;
        }
        for(int k=0;k<END.length;k++){
            int[] link=next[k]=new int[cost.length],dist=new int[cost.length];
            Arrays.fill(dist,Integer.MAX_VALUE);Arrays.fill(link,-1);
            PriorityQueue<Node> q=new PriorityQueue<>(Comparator.comparingInt(Node::d));
            q.add(new Node(END[k],0));dist[END[k]]=0;link[END[k]]=END[k];
            while(!q.isEmpty()){
                Node node=q.poll();int p=node.p;
                if(node.d!=dist[p])continue;
                for(int j=0;j<8;j++){
                    int x=DX[j],z=DZ[j]*W,t=p+x+z;
                    if(cost[t]==0 || cost[p+x]==0 || cost[p+z]==0)continue;
                    int d=dist[p]+(cost[t]+cost[p])*(j<4?10:14);
                    if(d<dist[t]){
                        dist[t]=d;link[t]=p;q.add(new Node(t,d));
                    }
                }
            }
            if(link[START[k]]<0)throw new IllegalStateException("unreachable "+mode+"/"+k);
        }
    }
    int cell(double x,double z){
        if(x<1 || x>=159 || z<1 || z>=159)return 0;
        return at((int)x,(int)z);
    }
    boolean clear(double x,double z,double tx,double tz){
        double dx=(tx-x)/16,dz=(tz-z)/16;
        for(int i=1;i<=16;i++){
            double u=x+i*dx,v=z+i*dz;
            if(cost[cell(u-.31,v-.31)]==0 || cost[cell(u+.31,v-.31)]==0 ||
               cost[cell(u-.31,v+.31)]==0 || cost[cell(u+.31,v+.31)]==0)return false;
        }
        return true;
    }
    int steer(int k,double x,double z){
        int p=cell(x,z);int[] link=next[k];
        if(link[p]<0){
            // A short lateral shove may move a husk just outside the route ribbon.
            double best=6.26;int candidate=-1;
            for(int i=-2;i<=2;i++)for(int j=-2;j<=2;j++){
                int t=cell(x+i,z+j);
                if(link[t]<0)continue;
                double dx=t%W+.5-x,dz=t/W+.5-z,d=dx*dx+dz*dz;
                if(d<best){best=d;candidate=t;}
            }
            return candidate;
        }
        int t=link[p],goal=t;
        for(int i=1;i<5 && t!=END[k];i++){
            t=link[t];
            if(!clear(x,z,t%W+.5,t/W+.5))break;
            goal=t;
        }
        return goal;
    }
    public static void main(String[] args)throws Exception{
        byte[] floor=java.nio.file.Files.readAllBytes(java.nio.file.Path.of(args[0]));
        for(int m=0;m<12;m++){
            FungusRoutes r=new FungusRoutes(floor,m);
            for(int k=0;k<END.length;k++){
                int p=START[k],n=0;
                System.out.print(m+" "+k);
                while(true){
                    System.out.print(" "+p%W+","+p/W);
                    if(p==END[k])break;
                    p=r.next[k][p];if(p<0||++n>275)throw new AssertionError();
                }
                System.out.println();
            }
        }
    }
}
