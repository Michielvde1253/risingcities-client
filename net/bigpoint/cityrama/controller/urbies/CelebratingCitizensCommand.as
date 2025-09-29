package net.bigpoint.cityrama.controller.urbies
{
   import com.baseoneonline.flash.geom.IntPoint;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.controller.field.CitizenControlCommand;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.urbies.CitizenConstants;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CelebratingCitizensCommand extends CitizenControlCommand implements ICommand
   {
      public function CelebratingCitizensCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc5_:* = 0;
         var _loc6_:IntPoint = null;
         var _loc7_:* = 0;
         var _loc8_:Vector.<IntPoint> = null;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc2_:BillboardObjectVo = BillboardObjectVo(param1.getBody());
         var _loc3_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         var _loc4_:Vector.<PlaneObjectVo> = this.customSearchForStreet(_loc2_);
         if(_loc4_.length)
         {
            try
            {
               _loc5_ = Math.floor(_loc4_.length * Math.random());
               _loc6_ = new IntPoint(_loc4_[_loc5_].matrixCoordinates.x,_loc4_[_loc5_].matrixCoordinates.y);
               if(!(_loc14_ && Boolean(this)))
               {
                  §§push(5);
                  if(_loc13_ || Boolean(param1))
                  {
                     §§push(int(§§pop() + Math.floor(Math.random() * CitizenConstants.INAUGURATE_DISTANCE)));
                  }
                  _loc7_ = §§pop();
               }
               _loc8_ = _loc3_.pathwalkManager.terrain.getDistanceBasedPath(_loc6_,_loc7_,"walkable");
               if(_loc8_.length)
               {
                  if(_loc13_)
                  {
                     §§push(int(Math.floor(_loc8_.length * Math.random())));
                     if(!(_loc14_ && Boolean(_loc2_)))
                     {
                        _loc9_ = §§pop();
                        if(_loc13_)
                        {
                           this.spawnCarCitizen(_loc8_[_loc9_],_loc6_);
                           if(_loc13_ || Boolean(param1))
                           {
                              addr295:
                              §§push(int(_loc2_.configPlayfieldItemVo.sizeX * _loc2_.configPlayfieldItemVo.sizeY));
                              if(_loc13_)
                              {
                                 _loc10_ = §§pop();
                                 if(_loc13_ || Boolean(this))
                                 {
                                    §§push(0);
                                    if(_loc13_)
                                    {
                                       _loc11_ = §§pop();
                                       if(_loc13_ || Boolean(param1))
                                       {
                                       }
                                    }
                                 }
                              }
                              loop0:
                              while(§§pop() < _loc10_ * CitizenConstants.INAUGURATE_MODIFIER)
                              {
                                 §§push(5);
                                 if(_loc13_ || Boolean(_loc2_))
                                 {
                                 }
                                 while(true)
                                 {
                                    _loc7_ = §§pop();
                                    if(_loc14_)
                                    {
                                    }
                                    break loop0;
                                 }
                              }
                              addr295:
                           }
                           while(true)
                           {
                              §§push(int(Math.floor(_loc4_.length * Math.random())));
                              if(_loc13_)
                              {
                                 _loc5_ = §§pop();
                                 if(_loc13_ || Boolean(param1))
                                 {
                                 }
                              }
                              §§goto(addr295);
                           }
                        }
                        while(true)
                        {
                           _loc6_ = new IntPoint(_loc4_[_loc5_].matrixCoordinates.x,_loc4_[_loc5_].matrixCoordinates.y);
                           _loc8_ = _loc3_.pathwalkManager.terrain.getDistanceBasedPath(_loc6_,_loc7_,"walkable");
                           if(_loc13_ || Boolean(param1))
                           {
                              _loc9_ = Math.floor(_loc8_.length * Math.random());
                              if(_loc13_ || Boolean(this))
                              {
                                 this.spawnNormalCitizen(_loc8_[_loc9_],_loc6_);
                                 if(_loc14_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                              _loc11_++;
                           }
                           addr294:
                           while(true)
                           {
                              §§goto(addr295);
                           }
                        }
                     }
                     while(true)
                     {
                        §§push(int(§§pop() + Math.floor(Math.random() * CitizenConstants.INAUGURATE_DISTANCE)));
                        if(_loc13_ || Boolean(this))
                        {
                           §§goto(addr206);
                        }
                        §§goto(addr295);
                     }
                  }
                  §§goto(addr294);
               }
            }
            catch(e:Error)
            {
            }
         }
      }
      
      private function customSearchForStreet(param1:BillboardObjectVo, param2:Boolean = false) : Vector.<PlaneObjectVo>
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:Rectangle = param1.matrixCoordinates;
         var _loc4_:Vector.<PlaneObjectVo> = this.getValidStreet(_loc3_);
         §§push(_loc4_.length == 0);
         if(_loc6_)
         {
            §§push(§§pop());
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     §§pop();
                     §§goto(addr74);
                  }
                  addr66:
                  if(§§pop())
                  {
                     if(_loc6_ || Boolean(param1))
                     {
                        addr74:
                        if(_loc6_)
                        {
                           §§push(param1 is DecorationFieldObjectVo);
                           if(_loc5_)
                           {
                           }
                           addr65:
                           §§push(!§§pop());
                        }
                        _loc3_.topLeft = new Point(_loc3_.topLeft.x - 2,_loc3_.topLeft.y - 2);
                        if(!(_loc5_ && param2))
                        {
                           _loc3_.bottomRight = new Point(_loc3_.bottomRight.x + 2,_loc3_.bottomRight.y + 2);
                        }
                        §§goto(addr116);
                     }
                     addr116:
                     return this.customSearchForStreet(param1,true);
                  }
                  §§goto(addr74);
               }
            }
            addr44:
            if(§§pop())
            {
               if(!_loc5_)
               {
                  §§pop();
                  if(!(_loc5_ && param2))
                  {
                     §§push(param2);
                     if(_loc6_)
                     {
                        §§goto(addr65);
                     }
                  }
                  §§goto(addr74);
               }
            }
            §§goto(addr66);
         }
         §§goto(addr44);
         §§push(§§pop());
      }
      
      override protected function getValidStreet(param1:Rectangle) : Vector.<PlaneObjectVo>
      {
         return super.getValidStreet(param1);
      }
      
      override protected function spawnCarCitizen(param1:IntPoint, param2:IntPoint) : void
      {
      }
      
      override protected function spawnNormalCitizen(param1:IntPoint, param2:IntPoint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super.spawnNormalCitizen(param1,param2);
         }
      }
   }
}

