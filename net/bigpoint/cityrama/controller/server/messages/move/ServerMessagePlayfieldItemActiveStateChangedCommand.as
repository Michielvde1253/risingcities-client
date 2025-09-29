package net.bigpoint.cityrama.controller.server.messages.move
{
   import net.bigpoint.cityrama.model.buffSystem.NeedMatrixProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.ground.PlaneProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessagePlayfieldItemActiveStateChangedCommand extends SimpleCommand
   {
      public function ServerMessagePlayfieldItemActiveStateChangedCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc15_:Boolean = true;
         var _loc16_:Boolean = false;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:IPlaneObject = null;
         var _loc11_:BillboardObject = null;
         var _loc12_:Number = NaN;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:PlaneProxy = super.facade.retrieveProxy(PlaneProxy.NAME) as PlaneProxy;
         var _loc4_:SecurityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
         var _loc5_:MessageVo = MessageVo(param1.getBody());
         if(!_loc5_.json)
         {
            if(!_loc16_)
            {
               return;
            }
         }
         var _loc6_:Vector.<Number> = new Vector.<Number>();
         var _loc7_:Vector.<Number> = new Vector.<Number>();
         var _loc13_:* = 0;
         var _loc14_:* = _loc5_.json.act.a;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc14_,_loc13_));
            if(_loc15_)
            {
               if(!§§pop())
               {
                  if(!(_loc16_ && Boolean(this)))
                  {
                     if(!_loc16_)
                     {
                        if(!_loc16_)
                        {
                           §§push(0);
                           if(!(_loc16_ && Boolean(param1)))
                           {
                              _loc13_ = §§pop();
                              if(_loc15_)
                              {
                                 _loc14_ = _loc5_.json.act.d;
                                 loop1:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc14_,_loc13_));
                                    if(_loc15_)
                                    {
                                       if(§§pop())
                                       {
                                          _loc9_ = §§nextvalue(_loc13_,_loc14_);
                                          if(_loc15_)
                                          {
                                             _loc7_.push(_loc9_ as Number);
                                          }
                                          continue;
                                       }
                                       if(_loc15_ || Boolean(_loc2_))
                                       {
                                          addr189:
                                          if(!_loc16_)
                                          {
                                             if(_loc16_ && Boolean(_loc3_))
                                             {
                                             }
                                             addr372:
                                             §§push(0);
                                          }
                                          _loc14_ = _loc6_;
                                          if(_loc15_)
                                          {
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc14_,_loc13_));
                                                if(!(_loc16_ && Boolean(_loc3_)))
                                                {
                                                   break loop0;
                                                }
                                                break loop1;
                                             }
                                             addr345:
                                          }
                                          while(true)
                                          {
                                             _loc11_ = _loc2_.getBillboardById(_loc12_);
                                             if(!_loc11_)
                                             {
                                                if(!(_loc16_ && Boolean(param1)))
                                                {
                                                   _loc10_ = _loc2_.getPlaneObjectById(_loc12_);
                                                   if(!_loc10_)
                                                   {
                                                      if(_loc15_)
                                                      {
                                                         break;
                                                      }
                                                      addr264:
                                                      _loc3_.updateObject(_loc10_);
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc10_.objectVo);
                                                      if(_loc15_ || Boolean(param1))
                                                      {
                                                         §§pop().isConnectedToStreet = true;
                                                         if(_loc15_)
                                                         {
                                                            §§push(_loc10_.objectVo);
                                                         }
                                                      }
                                                      §§pop().groundDTO.active = true;
                                                      if(_loc15_ || Boolean(param1))
                                                      {
                                                         §§goto(addr264);
                                                      }
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                _loc11_.billboardObjectVo.isConnectedToStreet = true;
                                                if(_loc15_ || Boolean(_loc3_))
                                                {
                                                   _loc11_.invalidateIconStateManager();
                                                   if(!_loc16_)
                                                   {
                                                      §§push(_loc11_ is ResidentialFieldObject);
                                                      if(_loc15_ || Boolean(param1))
                                                      {
                                                         if(!§§pop())
                                                         {
                                                            if(_loc15_ || Boolean(_loc2_))
                                                            {
                                                               §§pop();
                                                               if(_loc15_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                            }
                                                            addr336:
                                                            if(§§pop())
                                                            {
                                                               if(_loc16_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr320:
                                                      if(§§pop())
                                                      {
                                                         if(_loc15_ || Boolean(param1))
                                                         {
                                                            this.activateNeeds(_loc11_);
                                                            if(_loc15_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr336);
                                                      §§push(_loc11_ is IEmergencyInfrastructure);
                                                   }
                                                   §§push(_loc11_ is ShopFieldObject);
                                                   if(_loc15_ || Boolean(param1))
                                                   {
                                                      §§goto(addr320);
                                                   }
                                                   §§goto(addr336);
                                                }
                                                _loc4_.addObject((_loc11_ as IEmergencyInfrastructure).emergencyFieldObjectVo);
                                             }
                                             §§goto(addr345);
                                          }
                                          return;
                                          addr201:
                                       }
                                       if(_loc15_ || Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    break;
                                 }
                                 loop3:
                                 while(§§pop())
                                 {
                                    _loc12_ = §§nextvalue(_loc13_,_loc14_);
                                    while(true)
                                    {
                                       _loc11_ = _loc2_.getBillboardById(_loc12_);
                                       if(!_loc11_)
                                       {
                                          addr513:
                                          if(!_loc16_)
                                          {
                                             _loc10_ = _loc2_.getPlaneObjectById(_loc12_);
                                             if(_loc10_)
                                             {
                                                if(!_loc16_)
                                                {
                                                   _loc10_.objectVo.isConnectedToStreet = false;
                                                }
                                             }
                                          }
                                          while(true)
                                          {
                                             continue loop3;
                                          }
                                          addr513:
                                       }
                                       else
                                       {
                                          §§push(_loc11_.billboardObjectVo);
                                          if(!_loc16_)
                                          {
                                             §§pop().isConnectedToStreet = false;
                                             addr478:
                                             if(!_loc16_)
                                             {
                                                §§push(_loc11_.billboardObjectVo);
                                             }
                                             this.deactivateNeeds(_loc11_);
                                             if(_loc15_ || Boolean(_loc3_))
                                             {
                                             }
                                             _loc4_ = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
                                             _loc4_.removeObject((_loc11_ as IEmergencyInfrastructure).emergencyFieldObjectVo);
                                             §§goto(addr513);
                                          }
                                          §§pop().resetHarvestTimer();
                                          if(!(_loc16_ && Boolean(_loc3_)))
                                          {
                                             _loc11_.invalidateIconStateManager();
                                             if(_loc15_ || Boolean(_loc3_))
                                             {
                                                §§push(_loc11_ is ResidentialFieldObject);
                                                if(!_loc16_)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(!(_loc16_ && Boolean(param1)))
                                                      {
                                                         §§pop();
                                                         if(!(_loc16_ && Boolean(_loc3_)))
                                                         {
                                                            §§push(_loc11_ is ShopFieldObject);
                                                            if(_loc16_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      addr498:
                                                      if(!§§pop())
                                                      {
                                                      }
                                                      §§goto(addr513);
                                                   }
                                                }
                                                if(§§pop())
                                                {
                                                   if(_loc15_)
                                                   {
                                                      §§goto(addr478);
                                                   }
                                                }
                                             }
                                             §§goto(addr478);
                                          }
                                       }
                                       §§goto(addr498);
                                    }
                                 }
                                 addr514:
                              }
                              if(!_loc16_)
                              {
                                 §§goto(addr372);
                              }
                              §§goto(addr517);
                           }
                           §§goto(addr373);
                        }
                        §§push(0);
                        if(_loc15_ || Boolean(_loc2_))
                        {
                           _loc13_ = §§pop();
                           if(!(_loc16_ && Boolean(this)))
                           {
                              §§goto(addr189);
                           }
                        }
                        §§goto(addr373);
                     }
                     _loc14_ = _loc7_;
                     if(_loc15_ || Boolean(param1))
                     {
                        §§goto(addr513);
                     }
                     §§goto(addr398);
                  }
                  addr373:
                  _loc13_ = §§pop();
                  if(_loc15_ || Boolean(_loc2_))
                  {
                  }
               }
               _loc8_ = §§nextvalue(_loc13_,_loc14_);
               if(!(_loc16_ && Boolean(param1)))
               {
                  _loc6_.push(_loc8_ as Number);
               }
               continue;
               addr517:
               return;
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               if(_loc15_ || Boolean(_loc2_))
               {
                  §§goto(addr361);
               }
               §§goto(addr515);
            }
            else
            {
               _loc12_ = §§nextvalue(_loc13_,_loc14_);
               §§goto(addr201);
            }
         }
      }
      
      public function deactivateNeeds(param1:BillboardObject) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:ShopFieldObject = null;
         var _loc2_:NeedMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            §§push(param1 is ResidentialFieldObject);
            if(!_loc4_)
            {
               §§goto(addr110);
            }
            if(§§pop())
            {
               §§goto(addr52);
            }
            §§goto(addr110);
         }
         addr110:
         if(§§pop())
         {
            if(!_loc5_)
            {
               addr52:
               _loc3_ = param1 as ShopFieldObject;
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(_loc3_.shopFieldObjectVo);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§pop().formerPosition = param1.billboardObjectVo.matrix3dCoordinates;
                     if(_loc5_)
                     {
                        _loc2_.updateShopsOldResidentials((param1 as ShopFieldObject).shopFieldObjectVo);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                        }
                     }
                     _loc2_.removeShop(_loc3_);
                     if(_loc5_)
                     {
                     }
                  }
                  addr108:
                  §§pop().formerPosition = null;
               }
               §§goto(addr108);
               §§push((param1 as ShopFieldObject).shopFieldObjectVo);
            }
         }
         else
         {
            §§push(param1 is ShopFieldObject);
         }
      }
      
      public function activateNeeds(param1:BillboardObject) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:ShopFieldObject = null;
         var _loc2_:NeedMatrixProxy = facade.retrieveProxy(NeedMatrixProxy.NAME) as NeedMatrixProxy;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(param1 is ResidentialFieldObject);
            if(_loc5_)
            {
               §§goto(addr125);
            }
            if(§§pop())
            {
               §§goto(addr65);
            }
            §§goto(addr125);
         }
         _loc2_.addResidential((param1 as ResidentialFieldObject).residentialFieldObjectVo);
         if(!(_loc5_ || Boolean(this)))
         {
            §§goto(addr65);
         }
         addr125:
         if(§§pop())
         {
            if(_loc4_)
            {
            }
            addr65:
            _loc3_ = param1 as ShopFieldObject;
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(_loc3_.shopFieldObjectVo);
               if(_loc5_)
               {
                  §§pop().formerPosition = param1.billboardObjectVo.matrix3dCoordinates;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     _loc2_.addShop(param1 as ShopFieldObject);
                     if(_loc5_)
                     {
                        _loc2_.updateShop((param1 as ShopFieldObject).shopFieldObjectVo);
                        if(_loc4_ && Boolean(_loc3_))
                        {
                        }
                     }
                  }
               }
               addr123:
               §§pop().formerPosition = null;
            }
            §§goto(addr123);
            §§push((param1 as ShopFieldObject).shopFieldObjectVo);
         }
         else
         {
            §§push(param1 is ShopFieldObject);
         }
      }
   }
}

