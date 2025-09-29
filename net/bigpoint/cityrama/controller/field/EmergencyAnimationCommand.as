package net.bigpoint.cityrama.controller.field
{
   import com.baseoneonline.flash.geom.IntPoint;
   import flash.errors.IllegalOperationError;
   import flash.geom.Rectangle;
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.SlotProfessionalVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.EmergencyCitizenSpawnVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import org.puremvc.as3.interfaces.INotification;
   
   public class EmergencyAnimationCommand extends CitizenControlCommand
   {
      private var _soundProxy:SoundProxy;
      
      public function EmergencyAnimationCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc19_:Boolean = true;
         var _loc20_:Boolean = false;
         var _loc2_:EmergencyCitizenSpawnVo = null;
         var _loc4_:Rectangle = null;
         var _loc5_:int = 0;
         var _loc6_:IntPoint = null;
         var _loc7_:int = 0;
         var _loc8_:IntPoint = null;
         var _loc9_:* = null;
         var _loc10_:Rectangle = null;
         var _loc11_:BillboardObjectVo = null;
         var _loc12_:Vector.<PlaneObjectVo> = null;
         var _loc13_:PlayfieldObjectsProxy = null;
         var _loc14_:* = 0;
         var _loc15_:Number = NaN;
         var _loc16_:Vector.<InfrastructureBuildingFieldObject> = null;
         var _loc17_:SlotProfessionalVo = null;
         var _loc18_:PathWalkProxy = null;
         if(_loc19_ || Boolean(param1))
         {
            if(param1.getBody() == null)
            {
               _loc4_ = PlayfieldObjectsProxy(facade.retrieveProxy(PlayfieldObjectsProxy.NAME)).getTownHall().billboardObjectVo.matrix3dCoordinates;
            }
            addr105:
            var _loc3_:Vector.<PlaneObjectVo> = this.getValidStreet(_loc4_);
            if(!(_loc20_ && Boolean(_loc2_)))
            {
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
               if(_loc19_ || Boolean(param1))
               {
                  if(_loc3_.length)
                  {
                     if(_loc20_)
                     {
                     }
                     addr146:
                     _loc6_ = new IntPoint(_loc3_[_loc5_].matrixCoordinates.x,_loc3_[_loc5_].matrixCoordinates.y);
                     _loc13_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                     if(!(_loc20_ && Boolean(_loc3_)))
                     {
                        if(_loc2_ != null)
                        {
                           if(!(_loc20_ && Boolean(param1)))
                           {
                              _loc17_ = _loc2_.slotProfessionalVos[0];
                              §§push(_loc17_.professional);
                              if(!(_loc20_ && Boolean(param1)))
                              {
                                 §§push(§§pop().configSpecialisation);
                                 if(_loc19_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop().department);
                                    if(!(_loc20_ && Boolean(_loc2_)))
                                    {
                                       §§push(§§pop());
                                    }
                                    _loc9_ = §§pop();
                                    if(_loc19_)
                                    {
                                       §§push(_loc17_.professional);
                                       if(_loc19_)
                                       {
                                          §§push(§§pop().configSpecialisation);
                                          if(_loc19_)
                                          {
                                          }
                                          addr252:
                                          _loc15_ = Number(§§pop().gfxId);
                                       }
                                    }
                                    addr254:
                                 }
                                 §§push(§§pop().rank);
                                 if(!(_loc20_ && Boolean(this)))
                                 {
                                    §§push(§§pop());
                                    if(_loc19_)
                                    {
                                       _loc14_ = §§pop();
                                       if(_loc19_)
                                       {
                                          §§push(_loc17_.professional);
                                       }
                                       §§goto(addr254);
                                    }
                                 }
                              }
                              §§goto(addr252);
                              §§push(§§pop().configSpecialisation);
                           }
                        }
                        else
                        {
                           §§push(1);
                           if(!(_loc20_ && Boolean(param1)))
                           {
                              _loc14_ = §§pop();
                              if(_loc19_)
                              {
                              }
                              addr271:
                              §§push(ServerTagConstants.FIRE_DEPARTMENT);
                              if(!_loc20_)
                              {
                                 §§push(§§pop());
                              }
                              _loc9_ = §§pop();
                           }
                           addr267:
                           _loc15_ = §§pop();
                           if(!_loc20_)
                           {
                              §§goto(addr271);
                           }
                        }
                        _loc16_ = _loc13_.getInfrastructureBuildingByDepartmentTag(_loc9_);
                        §§push(_loc16_ == null);
                        if(_loc19_ || Boolean(param1))
                        {
                           if(!§§pop())
                           {
                              if(!(_loc20_ && Boolean(param1)))
                              {
                                 §§pop();
                                 addr309:
                                 if(!_loc20_)
                                 {
                                    §§push(_loc16_.length == 0);
                                 }
                                 _loc8_ = (_loc18_ = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy).pathwalkManager.terrain.getDistanceBasedPath(_loc6_,5,Terrain.TYPE_ALL_TERRAINS)[0];
                                 if(!(_loc20_ && Boolean(param1)))
                                 {
                                    addr398:
                                    if(this.spawnCarForMissionCitizen(_loc8_,_loc6_,this.urbieXmlBySpecialisation(_loc15_,_loc14_)))
                                    {
                                       if(_loc20_)
                                       {
                                       }
                                    }
                                 }
                                 this._soundProxy.playEmergencyCitizenSound(_loc9_);
                              }
                           }
                        }
                        if(§§pop())
                        {
                           §§goto(addr309);
                        }
                        else
                        {
                           _loc11_ = _loc16_[0].emergencyFieldObjectVo as BillboardObjectVo;
                           _loc10_ = _loc11_.matrixCoordinates;
                           _loc12_ = this.getValidStreet(_loc10_);
                           if(_loc12_.length == 0)
                           {
                              if(!(_loc20_ && Boolean(param1)))
                              {
                                 return;
                              }
                           }
                           _loc7_ = Math.floor(_loc12_.length * Math.random());
                           _loc8_ = new IntPoint(_loc12_[_loc7_].matrixCoordinates.x,_loc12_[_loc7_].matrixCoordinates.y);
                        }
                        §§goto(addr398);
                     }
                     §§goto(addr267);
                     §§push(1100002);
                  }
                  return;
               }
            }
            _loc5_ = Math.floor(_loc3_.length * Math.random());
            §§goto(addr146);
         }
         _loc2_ = EmergencyCitizenSpawnVo(param1.getBody());
         if(_loc19_ || Boolean(_loc3_))
         {
            _loc2_.slotProfessionalVos = _loc2_.slotProfessionalVos.sort(this.sortProfessionalsBySlotNr);
         }
         _loc4_ = _loc2_.billboardObjectVo.matrixCoordinates;
         §§goto(addr105);
      }
      
      private function urbieXmlBySpecialisation(param1:Number, param2:int) : String
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:String = "";
         var _loc4_:* = param1;
         if(_loc5_)
         {
            §§push(1100002);
            if(_loc5_)
            {
               §§push(_loc4_);
               if(_loc5_ || Boolean(_loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§push(0);
                        if(_loc6_)
                        {
                           addr378:
                        }
                     }
                     else
                     {
                        addr146:
                        §§push(3);
                        if(!_loc5_)
                        {
                           addr268:
                        }
                     }
                  }
                  else
                  {
                     §§push(1100003);
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(_loc4_);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc5_)
                              {
                                 §§push(1);
                                 if(_loc6_ && Boolean(param1))
                                 {
                                    addr327:
                                 }
                              }
                              else
                              {
                                 addr347:
                                 §§push(11);
                                 if(!(_loc5_ || Boolean(_loc3_)))
                                 {
                                    addr364:
                                    §§push(_loc4_);
                                    if(_loc6_)
                                    {
                                    }
                                    addr395:
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc5_)
                                       {
                                          §§push(13);
                                          if(_loc5_ || Boolean(param1))
                                          {
                                             addr406:
                                          }
                                       }
                                       else
                                       {
                                          addr424:
                                          §§push(14);
                                          if(_loc5_ || Boolean(param1))
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(1112006);
                                       if(_loc5_ || Boolean(param1))
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           else
                           {
                              §§push(1100004);
                              if(!_loc6_)
                              {
                                 §§push(_loc4_);
                                 if(_loc5_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc6_ && Boolean(param2)))
                                       {
                                          §§push(2);
                                          if(_loc5_)
                                          {
                                          }
                                       }
                                       addr277:
                                       §§push(_loc4_);
                                       if(_loc5_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc5_)
                                             {
                                                §§push(8);
                                                if(!_loc5_)
                                                {
                                                   §§goto(addr364);
                                                }
                                             }
                                             §§goto(addr424);
                                          }
                                          else
                                          {
                                             §§push(1110006);
                                             if(_loc5_)
                                             {
                                                §§push(_loc4_);
                                                if(_loc6_)
                                                {
                                                }
                                                addr344:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!_loc6_)
                                                   {
                                                      §§goto(addr347);
                                                   }
                                                   addr375:
                                                   §§push(12);
                                                   if(!_loc6_)
                                                   {
                                                      §§goto(addr378);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(1120004);
                                                   if(!(_loc6_ && Boolean(param1)))
                                                   {
                                                      §§goto(addr364);
                                                   }
                                                }
                                                §§goto(addr406);
                                             }
                                          }
                                       }
                                       if(§§pop() === §§pop())
                                       {
                                          if(!_loc6_)
                                          {
                                             addr296:
                                             §§push(9);
                                             if(_loc5_ || Boolean(this))
                                             {
                                                addr304:
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr347);
                                          }
                                       }
                                       else
                                       {
                                          §§push(1120002);
                                          if(_loc5_ || Boolean(param1))
                                          {
                                             §§push(_loc4_);
                                             if(_loc5_)
                                             {
                                                addr316:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!(_loc6_ && Boolean(this)))
                                                   {
                                                      addr324:
                                                      §§push(10);
                                                      if(!_loc6_)
                                                      {
                                                         §§goto(addr327);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr364);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(1120003);
                                                   if(_loc6_ && Boolean(param2))
                                                   {
                                                   }
                                                }
                                                §§goto(addr424);
                                             }
                                             §§goto(addr344);
                                          }
                                       }
                                       §§goto(addr406);
                                    }
                                    else
                                    {
                                       §§push(1100005);
                                       if(!(_loc6_ && Boolean(_loc3_)))
                                       {
                                          §§push(_loc4_);
                                          if(_loc6_)
                                          {
                                          }
                                          addr166:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc6_ && Boolean(param1)))
                                             {
                                                §§push(4);
                                                if(!(_loc5_ || Boolean(_loc3_)))
                                                {
                                                   addr235:
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr296);
                                             }
                                          }
                                          else
                                          {
                                             §§push(1110002);
                                             if(!_loc6_)
                                             {
                                                §§push(_loc4_);
                                                if(!(_loc6_ && Boolean(param1)))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc6_)
                                                      {
                                                         §§push(5);
                                                         if(_loc6_)
                                                         {
                                                            §§goto(addr277);
                                                         }
                                                      }
                                                      §§goto(addr375);
                                                   }
                                                   else
                                                   {
                                                      §§push(1110003);
                                                      if(!(_loc6_ && Boolean(_loc3_)))
                                                      {
                                                         §§push(_loc4_);
                                                         if(_loc5_ || Boolean(_loc3_))
                                                         {
                                                         }
                                                         §§goto(addr277);
                                                      }
                                                   }
                                                   §§goto(addr304);
                                                }
                                             }
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc6_)
                                    {
                                       §§goto(addr146);
                                    }
                                    §§goto(addr268);
                                 }
                                 else
                                 {
                                    §§push(1100006);
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       §§push(_loc4_);
                                       if(_loc5_ || Boolean(param1))
                                       {
                                          §§goto(addr166);
                                       }
                                       addr252:
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc6_ && Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr347);
                                       }
                                       else
                                       {
                                          §§push(1110005);
                                          if(!(_loc6_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr277);
                                          }
                                       }
                                       addr387:
                                       §§push(_loc4_);
                                       if(_loc5_ || Boolean(param2))
                                       {
                                          §§goto(addr395);
                                       }
                                    }
                                 }
                                 §§goto(addr406);
                              }
                              §§push(_loc4_);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 §§goto(addr344);
                              }
                           }
                           addr423:
                           if(§§pop() === §§pop())
                           {
                              §§goto(addr424);
                           }
                           else
                           {
                              §§push(15);
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§goto(addr375);
                           }
                           else
                           {
                              §§goto(addr424);
                           }
                        }
                        else
                        {
                           §§push(1120005);
                           if(_loc5_ || Boolean(param2))
                           {
                              §§goto(addr387);
                           }
                        }
                        §§goto(addr364);
                     }
                     §§goto(addr423);
                     §§push(_loc4_);
                  }
                  §§goto(addr437);
               }
               if(§§pop() === §§pop())
               {
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     §§push(6);
                     if(!_loc6_)
                     {
                        §§goto(addr235);
                     }
                     else
                     {
                        §§goto(addr387);
                     }
                  }
                  else
                  {
                     §§goto(addr324);
                  }
                  §§goto(addr364);
               }
               else
               {
                  §§push(1110004);
                  if(_loc5_ || Boolean(param2))
                  {
                     §§push(_loc4_);
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§goto(addr252);
                     }
                     §§goto(addr316);
                  }
                  §§goto(addr304);
               }
            }
            §§goto(addr437);
         }
         §§push(7);
         if(_loc5_ || Boolean(this))
         {
            §§goto(addr268);
         }
         else
         {
            §§goto(addr277);
         }
         return §§pop();
      }
      
      private function sortProfessionalsBySlotNr(param1:SlotProfessionalVo, param2:SlotProfessionalVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param2)))
         {
            §§push(param1.slotNo);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(param2.slotNo);
               if(!(_loc4_ && Boolean(param1)))
               {
                  if(§§pop() > §§pop())
                  {
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        §§push(-1);
                        if(_loc3_)
                        {
                           return §§pop();
                        }
                        §§goto(addr86);
                     }
                  }
                  else
                  {
                     §§push(param1.slotNo);
                  }
               }
               addr75:
               if(§§pop() < §§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(1);
                     if(!(_loc4_ && _loc3_))
                     {
                        addr86:
                        return §§pop();
                     }
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr75);
            §§push(param2.slotNo);
         }
         addr88:
         0;
         return §§pop();
      }
      
      override protected function getValidStreet(param1:Rectangle) : Vector.<PlaneObjectVo>
      {
         return super.getValidStreet(param1);
      }
      
      override protected function spawnCarForMissionCitizen(param1:IntPoint, param2:IntPoint, param3:String) : Boolean
      {
         return super.spawnCarForMissionCitizen(param1,param2,param3);
      }
      
      override protected function spawnNormalCitizen(param1:IntPoint, param2:IntPoint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super.spawnNormalCitizen(param1,param2);
         }
      }
   }
}

