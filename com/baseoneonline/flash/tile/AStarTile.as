package com.baseoneonline.flash.tile
{
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   
   public class AStarTile
   {
      private var _types:Vector.<String>;
      
      public var id:int;
      
      public function AStarTile(param1:Vector.<String>, param2:int = -1)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super();
            if(_loc4_)
            {
               this.id = param2;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr45);
            }
         }
         this._types = param1;
         addr45:
      }
      
      public function getUsable(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr98);
         }
         §§push(this._types.indexOf(param1) == -1);
         if(!_loc2_)
         {
            §§push(!§§pop());
            if(_loc3_)
            {
               return §§pop();
            }
            addr98:
            if(this._types.length)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(param1);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(Terrain.TYPE_ALL_TERRAINS);
                     if(_loc3_ || _loc3_)
                     {
                        if(§§pop() != §§pop())
                        {
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                     }
                     addr88:
                     §§push(§§pop() == §§pop());
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr96);
                     }
                  }
                  addr86:
                  §§goto(addr88);
                  §§push(Terrain.TYPE_ALL_TERRAINS);
               }
               §§goto(addr86);
               §§push(param1);
            }
            else
            {
               §§push(false);
            }
            return §§pop();
         }
         addr96:
         return §§pop();
      }
      
      public function addType(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1)
            {
               if(_loc2_)
               {
                  if(this._types.indexOf(param1) == -1)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr31);
         }
         this._types.push(param1);
         addr31:
      }
      
      public function removeType(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         while(this._types.indexOf(param1) != -1)
         {
            this._types.splice(this._types.indexOf(param1),1);
            if(!_loc3_)
            {
               break;
            }
         }
      }
      
      public function cleanTile() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._types = new Vector.<String>();
         }
      }
   }
}

