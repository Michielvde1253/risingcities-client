package net.bigpoint.cityrama.controller.field
{
   import com.baseoneonline.flash.geom.IntPoint;
   import flash.geom.Rectangle;
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.urbies.CitizenConstants;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MoveInAnimationCommand extends CitizenControlCommand
   {
      public function MoveInAnimationCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc6_:* = 0;
         var _loc7_:IntPoint = null;
         var _loc8_:* = 0;
         var _loc9_:Vector.<IntPoint> = null;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc12_:* = 0;
         var _loc2_:BillboardObjectVo = BillboardObjectVo(param1.getBody());
         var _loc3_:Rectangle = _loc2_.matrixCoordinates;
         var _loc4_:Vector.<PlaneObjectVo> = this.getValidStreet(_loc3_);
         var _loc5_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         if(!(_loc13_ && Boolean(param1)))
         {
            if(_loc4_.length)
            {
               if(_loc13_)
               {
               }
               addr74:
               _loc7_ = new IntPoint(_loc4_[_loc6_].matrixCoordinates.x,_loc4_[_loc6_].matrixCoordinates.y);
               if(!(_loc13_ && Boolean(_loc3_)))
               {
                  §§push(5);
                  if(_loc14_ || Boolean(_loc2_))
                  {
                     §§push(int(§§pop() + Math.floor(Math.random() * CitizenConstants.INAUGURATE_DISTANCE)));
                  }
                  _loc8_ = §§pop();
               }
               _loc9_ = _loc5_.pathwalkManager.terrain.getDistanceBasedPath(_loc7_,_loc8_,Terrain.TYPE_ALL_TERRAINS);
               if(_loc9_.length)
               {
                  if(!(_loc13_ && Boolean(param1)))
                  {
                     §§push(int(Math.floor(_loc9_.length * Math.random())));
                     if(!(_loc13_ && Boolean(_loc2_)))
                     {
                        _loc10_ = §§pop();
                        if(!_loc13_)
                        {
                           this.spawnCarCitizen(_loc9_[_loc10_],_loc7_);
                           if(_loc14_ || Boolean(this))
                           {
                              §§push(int(_loc2_.configPlayfieldItemVo.sizeX * _loc2_.configPlayfieldItemVo.sizeY));
                              if(!(_loc13_ && Boolean(_loc2_)))
                              {
                                 _loc11_ = §§pop();
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    §§push(0);
                                 }
                              }
                           }
                        }
                     }
                     _loc12_ = §§pop();
                  }
                  loop0:
                  while(true)
                  {
                     §§push(_loc12_);
                     while(true)
                     {
                        §§push(_loc11_);
                        while(true)
                        {
                           if(§§pop() < §§pop() * CitizenConstants.INAUGURATE_MODIFIER)
                           {
                              §§push(5);
                              if(_loc13_)
                              {
                                 break;
                              }
                              §§push(int(§§pop() + Math.floor(Math.random() * CitizenConstants.INAUGURATE_DISTANCE)));
                              if(!_loc14_)
                              {
                                 break;
                              }
                              _loc8_ = §§pop();
                              if(_loc13_ && Boolean(this))
                              {
                                 continue loop0;
                              }
                              §§push(int(Math.floor(_loc4_.length * Math.random())));
                              if(!(_loc13_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(_loc13_ && Boolean(param1))
                                 {
                                    continue;
                                 }
                                 _loc6_ = §§pop();
                                 if(_loc13_ && Boolean(_loc2_))
                                 {
                                    break;
                                 }
                              }
                              §§push(-1);
                              if(_loc13_ && Boolean(this))
                              {
                                 continue;
                              }
                              if(§§pop() != §§pop())
                              {
                                 if(!_loc14_)
                                 {
                                    continue loop0;
                                 }
                                 _loc7_ = new IntPoint(_loc4_[_loc6_].matrixCoordinates.x,_loc4_[_loc6_].matrixCoordinates.y);
                                 _loc9_ = _loc5_.pathwalkManager.terrain.getDistanceBasedPath(_loc7_,_loc8_,"walkable");
                                 if(!(_loc13_ && Boolean(_loc3_)))
                                 {
                                    _loc10_ = Math.floor(_loc9_.length * Math.random());
                                    if(_loc13_ && Boolean(_loc3_))
                                    {
                                    }
                                 }
                                 this.spawnNormalCitizen(_loc9_[_loc10_],_loc7_);
                              }
                              _loc12_++;
                              if(_loc14_ || Boolean(_loc2_))
                              {
                                 continue loop0;
                              }
                           }
                        }
                     }
                  }
               }
            }
            super.execute(param1);
            return;
         }
         _loc6_ = Math.floor(_loc4_.length * Math.random());
         §§goto(addr74);
      }
      
      override protected function getValidStreet(param1:Rectangle) : Vector.<PlaneObjectVo>
      {
         return super.getValidStreet(param1);
      }
      
      override protected function spawnCarCitizen(param1:IntPoint, param2:IntPoint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            super.spawnCarCitizen(param1,param2);
         }
      }
      
      override protected function spawnNormalCitizen(param1:IntPoint, param2:IntPoint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            super.spawnNormalCitizen(param1,param2);
         }
      }
   }
}

