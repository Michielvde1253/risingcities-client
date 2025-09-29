package net.bigpoint.as3toolbox.pathwalkmanager.walker.objects
{
   import com.baseoneonline.flash.geom.IntPoint;
   import net.bigpoint.as3toolbox.pathwalkmanager.PathWalkManager;
   import net.bigpoint.as3toolbox.pathwalkmanager.events.PathEvent;
   
   public class InfiniteWalker extends SimpleWalker
   {
      private var _pathTries:int;
      
      public function InfiniteWalker(param1:String, param2:String)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr51);
         }
         this._pathTries = 0;
         if(_loc4_ || _loc3_)
         {
            addr51:
            this.addEventListener(PathEvent.PATH_COMPLETE,this.handlePathNotPossible);
            if(!_loc3_)
            {
               addr59:
               this.addEventListener(PathEvent.PATH_NOT_POSSIBLE,this.handlePathNotPossible);
            }
            return;
         }
         §§goto(addr59);
      }
      
      override public function pathComplete() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:Vector.<IntPoint> = null;
         if(!(_loc5_ && _loc3_))
         {
            if(this._pathTries < 100)
            {
               if(_loc4_ || Boolean(this))
               {
                  waypoints.push(this.nextCell);
                  if(_loc5_ && _loc2_)
                  {
                  }
               }
               waypoints.push(PathWalkManager.instance.terrain.map.usableTiles[this.terrainType][Math.floor(PathWalkManager.instance.terrain.map.usableTiles[this.terrainType].length * Math.random())]);
            }
            §§goto(addr215);
         }
         _loc1_ = PathWalkManager.instance.terrain.calculatePath(this,this.terrainType);
         if(_loc4_ || _loc3_)
         {
            if(!_loc1_)
            {
               if(!(_loc5_ && _loc2_))
               {
                  var _loc2_:* = this;
                  §§push(_loc2_._pathTries);
                  if(_loc4_)
                  {
                     §§push(§§pop() + 1);
                  }
                  var _loc3_:* = §§pop();
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     _loc2_._pathTries = _loc3_;
                  }
                  if(!(_loc5_ && Boolean(this)))
                  {
                     this.handlePathNotPossible(null);
                     if(_loc5_ && _loc3_)
                     {
                        addr175:
                        this.handlePathNotPossible(null);
                        if(_loc4_)
                        {
                           §§goto(addr180);
                        }
                        else
                        {
                           addr200:
                           this._pathTries = 0;
                           if(_loc4_ || Boolean(_loc1_))
                           {
                           }
                           §§goto(addr215);
                        }
                     }
                  }
                  return;
               }
            }
            else if(_loc1_.length < 2)
            {
               if(!(_loc5_ && _loc3_))
               {
                  _loc2_ = this;
                  §§push(_loc2_._pathTries);
                  if(_loc4_)
                  {
                     §§push(§§pop() + 1);
                  }
                  _loc3_ = §§pop();
                  if(_loc4_)
                  {
                     _loc2_._pathTries = _loc3_;
                  }
                  if(_loc4_ || Boolean(_loc1_))
                  {
                     §§goto(addr175);
                  }
                  addr180:
                  return;
               }
               §§goto(addr215);
            }
            this.path = _loc1_;
            if(_loc4_ || Boolean(_loc1_))
            {
               §§goto(addr200);
            }
         }
         PathWalkManager.instance.walkman.runPath(this);
         addr215:
      }
      
      private function handlePathNotPossible(param1:PathEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.pathComplete();
         }
      }
   }
}

