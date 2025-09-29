package net.bigpoint.as3toolbox.pathwalkmanager.walker.objects
{
   import com.baseoneonline.flash.geom.IntPoint;
   import net.bigpoint.as3toolbox.pathwalkmanager.PathWalkManager;
   
   public class StaticWalker extends SimpleWalker
   {
      public function StaticWalker(param1:String, param2:String)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function set path(param1:Vector.<IntPoint>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.pathFound();
         }
      }
      
      override public function pathFound() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.x = this.waypoints[0].x * PathWalkManager.instance.terrain.tileSize;
            if(_loc2_ || Boolean(this))
            {
               this.y = this.waypoints[0].y * PathWalkManager.instance.terrain.tileSize;
               if(_loc1_ && _loc2_)
               {
               }
            }
            nextCell = this.waypoints[0];
            addr87:
            do
            {
               if(!this.waypoints.length)
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     break;
                  }
                  §§goto(addr107);
               }
               this.waypoints.pop();
            }
            while(!_loc1_);
            
            super.pathFound();
            addr107:
            return;
            addr74:
         }
         currentCell = this.waypoints[0];
         if(_loc2_ || _loc2_)
         {
            §§goto(addr74);
         }
         §§goto(addr87);
      }
      
      override public function pathComplete() : void
      {
      }
   }
}

