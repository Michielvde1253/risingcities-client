package net.bigpoint.as3toolbox.pathwalkmanager.walker
{
   import net.bigpoint.as3toolbox.pathwalkmanager.PathWalkManager;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   
   public class WalkerContainer
   {
      private var _walkers:Vector.<IWalker>;
      
      public function WalkerContainer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               this._walkers = new Vector.<IWalker>();
            }
         }
      }
      
      public function addWalker(param1:IWalker) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._walkers.push(param1);
            if(_loc3_ && Boolean(this))
            {
            }
            addr56:
            §§push(PathWalkManager.instance);
            if(_loc2_)
            {
               §§push(§§pop().walkman);
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr77);
               }
               §§goto(addr75);
            }
            addr75:
            §§pop().runPath(param1);
            addr77:
            if(§§pop().started)
            {
               if(_loc2_)
               {
                  §§push(PathWalkManager.instance);
               }
            }
            return;
            §§push(§§pop().walkman);
         }
         param1.path = PathWalkManager.instance.terrain.calculatePath(param1,param1.terrainType);
         if(!_loc3_)
         {
            §§goto(addr56);
         }
         §§goto(addr77);
      }
      
      public function killWalker(param1:IWalker) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            PathWalkManager.instance.walkman.stopWalker(param1);
         }
         while(this._walkers.indexOf(param1) != -1)
         {
            this._walkers.splice(this._walkers.indexOf(param1),1);
            if(!_loc2_)
            {
               break;
            }
         }
      }
      
      public function get walkers() : Vector.<IWalker>
      {
         return this._walkers;
      }
   }
}

