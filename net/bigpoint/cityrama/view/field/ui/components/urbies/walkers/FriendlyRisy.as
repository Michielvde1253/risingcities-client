package net.bigpoint.cityrama.view.field.ui.components.urbies.walkers
{
   import com.baseoneonline.flash.geom.IntPoint;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import net.bigpoint.as3toolbox.pathwalkmanager.PathWalkManager;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.FriendlyWalker;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.UrbieObject;
   
   public class FriendlyRisy extends FriendlyWalker
   {
      public static const CELL_CHANGED:String = "CELL_CHANGED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         CELL_CHANGED = "CELL_CHANGED";
      }
      
      public var urbiObj:UrbieObject;
      
      public function FriendlyRisy(param1:String, param2:String)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function cellChanged() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.cellChanged();
            if(!_loc1_)
            {
               dispatchEvent(new Event(CELL_CHANGED,false,true));
            }
         }
      }
      
      override public function cellUpdate() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:IWalker = null;
         if(!_loc7_)
         {
            if(!friends.length)
            {
               if(_loc6_ || Boolean(_loc1_))
               {
               }
            }
            var _loc2_:Point = this.getMovingDirection();
            var _loc3_:IntPoint = new IntPoint(Math.floor((this.urbiObj.x + this.urbiObj.width / 2 + _loc2_.x) / PathWalkManager.instance.terrain.tileSize),Math.floor((this.urbiObj.y + this.urbiObj.length / 2 + _loc2_.y) / PathWalkManager.instance.terrain.tileSize));
            for each(_loc1_ in PathWalkManager.instance.walkerContainer.walkers)
            {
               if(_loc6_ || Boolean(_loc1_))
               {
                  if(friends.indexOf(getDefinitionByName(getQualifiedClassName(_loc1_))) != -1)
                  {
                     if(_loc1_ === this)
                     {
                        if(_loc6_ || Boolean(_loc1_))
                        {
                           continue;
                        }
                        addr208:
                        friendsMetList.push(_loc1_);
                        if(_loc7_ && Boolean(_loc2_))
                        {
                           continue;
                        }
                     }
                     else
                     {
                        §§push(_loc1_.currentCell);
                        if(!(_loc7_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop().x);
                           if(!_loc7_)
                           {
                              §§push(_loc3_.x);
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(!_loc7_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc7_)
                                    {
                                    }
                                    addr185:
                                    if(§§pop())
                                    {
                                       if(!_loc7_)
                                       {
                                          addr188:
                                          continue;
                                       }
                                    }
                                    else
                                    {
                                       if(friendsMetList.indexOf(_loc1_) != -1)
                                       {
                                          continue;
                                       }
                                       if(_loc6_ || Boolean(_loc1_))
                                       {
                                          §§goto(addr208);
                                       }
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                       §§pop();
                                       if(_loc6_)
                                       {
                                          §§goto(addr171);
                                       }
                                       §§goto(addr188);
                                    }
                                 }
                                 §§goto(addr185);
                              }
                              addr176:
                              §§push(§§pop() == §§pop());
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§push(!§§pop());
                              }
                              §§goto(addr185);
                           }
                           addr174:
                           §§goto(addr176);
                           §§push(_loc3_.y);
                        }
                     }
                     friendMet();
                     continue;
                  }
                  if(_loc7_ && Boolean(this))
                  {
                     addr171:
                     §§push(_loc1_.currentCell);
                  }
                  §§goto(addr174);
                  §§push(§§pop().y);
               }
            }
            return;
         }
      }
      
      private function getMovingDirection() : Point
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         if(_loc3_)
         {
            §§push(nextCell == null);
            if(_loc3_ || Boolean(_loc1_))
            {
               §§push(!§§pop());
               if(_loc4_ && Boolean(this))
               {
               }
               §§goto(addr113);
            }
            if(§§pop())
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§pop();
                  if(_loc3_)
                  {
                     §§push(currentCell == null);
                     if(!_loc4_)
                     {
                        §§push(!§§pop());
                     }
                  }
                  §§goto(addr113);
               }
            }
            addr113:
            if(§§pop())
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(currentCell.x - nextCell.x);
                  if(_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        _loc1_ = §§pop();
                        if(_loc3_)
                        {
                        }
                     }
                     addr96:
                     _loc2_ = §§pop();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        return new Point(-18 * _loc1_,-18 * _loc2_);
                     }
                  }
                  addr95:
                  §§goto(addr96);
                  §§push(§§pop());
               }
            }
            return new Point(0,0);
         }
         §§goto(addr95);
         §§push(currentCell.y - nextCell.y);
      }
   }
}

