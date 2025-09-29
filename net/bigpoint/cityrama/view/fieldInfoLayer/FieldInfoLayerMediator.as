package net.bigpoint.cityrama.view.fieldInfoLayer
{
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayFieldHighlightedObjectsProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerConstructionVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerHeaderVo;
   import net.bigpoint.cityrama.view.field.FieldMediator;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   
   public class FieldInfoLayerMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "FieldInfoLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "FieldInfoLayerMediator";
      }
      
      private var _currentInfoLayer:FieldInfoComponent;
      
      private var _position:Point;
      
      private var _fieldInfoLayerProxy:FieldInfoLayerProxy;
      
      private var _highlightObjectsProxy:PlayFieldHighlightedObjectsProxy;
      
      public function FieldInfoLayerMediator(param1:Group)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._fieldInfoLayerProxy = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
            if(!_loc2_)
            {
               this._highlightObjectsProxy = facade.retrieveProxy(PlayFieldHighlightedObjectsProxy.NAME) as PlayFieldHighlightedObjectsProxy;
            }
         }
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_RESIDENTIAL,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_PRODUCTION,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_DECORATION,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_POWERPLANT,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EXPANSION,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_NEEDSHOP,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_BOULDER,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EVENT_SQUARE,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_TOWNHALL,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EMERGENCY,ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_INFRASTRUCTURE_DECORATION,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_INFRASTRUCTURE_BUILDING,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_SECURITY_GRADE,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_ACADEMY,ApplicationNotificationConstants
         .FIELD_INFOLAYER_SHOW_MYSTERYBUILDING,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_CINEMA,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_SCHEDULED_DROP,ApplicationNotificationConstants.LAYOUT_NEW_DIMENSIONS,ApplicationNotificationConstants.CONFIG_EVENTS_CHANGED,ApplicationNotificationConstants.EVENTS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:BillboardObject = null;
         var _loc3_:FieldInfoLayerConstructionVo = null;
         if(!(_loc5_ && Boolean(this)))
         {
            if(param1.getBody() as BillboardObject)
            {
               if(_loc6_ || Boolean(param1))
               {
                  this._position = this.isoToStage(param1.getBody() as BillboardObject);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     _loc2_ = param1.getBody() as BillboardObject;
                     if(!_loc5_)
                     {
                        §§push(Boolean(_loc2_));
                        if(_loc6_)
                        {
                           if(§§pop())
                           {
                              addr104:
                              if(_loc6_ || Boolean(param1))
                              {
                                 §§pop();
                                 if(_loc6_)
                                 {
                                    §§push(param1.getName() == ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_SECURITY_GRADE);
                                    if(_loc5_ && Boolean(_loc3_))
                                    {
                                    }
                                 }
                                 addr101:
                                 §§push(_loc2_.billboardObjectVo.isConnectedToStreet);
                              }
                              if(!§§pop())
                              {
                              }
                           }
                           addr93:
                           if(§§pop())
                           {
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 §§goto(addr101);
                              }
                           }
                        }
                        §§push(!§§pop());
                        if(_loc6_)
                        {
                           §§goto(addr93);
                        }
                        §§goto(addr104);
                     }
                     _loc3_ = this._fieldInfoLayerProxy.getVoForConstruction(_loc2_);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        if(_loc3_)
                        {
                           if(_loc6_)
                           {
                              this.showInfoLayer("constructionInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo,_loc2_) as FieldInfoLayerHeaderVo);
                              if(_loc6_ || Boolean(_loc3_))
                              {
                              }
                           }
                        }
                     }
                     return;
                  }
                  addr192:
                  §§push(_loc2_.billboardObjectVo.isExpansionObject);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     addr200:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        this.showInfoLayer("configItemInfoLayer",this._fieldInfoLayerProxy.getVoForConfig(_loc2_.billboardObjectVo.configPlayfieldItemVo) as FieldInfoLayerHeaderVo);
                        if(_loc5_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               var _loc4_:* = param1.getName();
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§push(ApplicationNotificationConstants.LAYOUT_NEW_DIMENSIONS);
                  if(!_loc5_)
                  {
                     §§push(_loc4_);
                     if(_loc6_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc6_)
                           {
                              §§push(0);
                              if(_loc5_ && Boolean(param1))
                              {
                                 addr1137:
                              }
                           }
                           else
                           {
                              addr1318:
                              §§push(19);
                              if(!_loc5_)
                              {
                                 addr1321:
                              }
                              else
                              {
                                 addr1334:
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_INFRASTRUCTURE_BUILDING);
                           if(!_loc5_)
                           {
                              §§push(_loc4_);
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc5_)
                                    {
                                       §§push(1);
                                       if(_loc5_ && Boolean(param1))
                                       {
                                          addr1238:
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr1318);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_INFRASTRUCTURE_DECORATION);
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       §§push(_loc4_);
                                       if(_loc6_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc6_ || Boolean(this))
                                             {
                                                §§push(2);
                                                if(!_loc6_)
                                                {
                                                   §§goto(addr1137);
                                                }
                                             }
                                             else
                                             {
                                                addr1158:
                                                §§push(12);
                                                if(!_loc5_)
                                                {
                                                   addr1161:
                                                }
                                                else
                                                {
                                                   addr1271:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_RESIDENTIAL);
                                             if(!(_loc5_ && Boolean(this)))
                                             {
                                                §§push(_loc4_);
                                                if(!(_loc5_ && Boolean(_loc3_)))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!(_loc5_ && Boolean(param1)))
                                                      {
                                                         §§push(3);
                                                         if(!_loc6_)
                                                         {
                                                            addr983:
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_PRODUCTION);
                                                      if(_loc6_)
                                                      {
                                                         §§push(_loc4_);
                                                         if(_loc6_)
                                                         {
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!_loc5_)
                                                               {
                                                                  §§push(4);
                                                                  if(!(_loc6_ || Boolean(_loc3_)))
                                                                  {
                                                                     §§goto(addr1161);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  addr1004:
                                                                  §§push(6);
                                                                  if(!_loc6_)
                                                                  {
                                                                     §§goto(addr1321);
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_DECORATION);
                                                               if(!(_loc5_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(_loc4_);
                                                                  if(_loc6_ || Boolean(_loc3_))
                                                                  {
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(_loc6_)
                                                                        {
                                                                           §§push(5);
                                                                           if(!_loc5_)
                                                                           {
                                                                              §§goto(addr983);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr1295:
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           addr1057:
                                                                           §§push(8);
                                                                           if(!(_loc6_ || Boolean(_loc3_)))
                                                                           {
                                                                              §§goto(addr1238);
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_POWERPLANT);
                                                                        if(_loc6_ || Boolean(this))
                                                                        {
                                                                           §§push(_loc4_);
                                                                           if(!_loc5_)
                                                                           {
                                                                              if(§§pop() === §§pop())
                                                                              {
                                                                                 if(!(_loc5_ && Boolean(this)))
                                                                                 {
                                                                                    §§goto(addr1004);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§goto(addr1057);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EXPANSION);
                                                                                 if(_loc5_ && Boolean(_loc2_))
                                                                                 {
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr1232:
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(!_loc5_)
                                                                              {
                                                                                 addr1235:
                                                                                 §§push(15);
                                                                                 if(_loc6_)
                                                                                 {
                                                                                    §§goto(addr1238);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr1257:
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr1268:
                                                                                 §§push(17);
                                                                                 if(!_loc5_)
                                                                                 {
                                                                                    §§goto(addr1271);
                                                                                 }
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_SCHEDULED_DROP);
                                                                              if(!_loc5_)
                                                                              {
                                                                                 §§push(_loc4_);
                                                                                 if(_loc6_)
                                                                                 {
                                                                                    addr1246:
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(_loc6_)
                                                                                       {
                                                                                          §§push(16);
                                                                                          if(!(_loc5_ && Boolean(param1)))
                                                                                          {
                                                                                             §§goto(addr1257);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          addr1292:
                                                                                          §§push(18);
                                                                                          if(_loc5_)
                                                                                          {
                                                                                             §§goto(addr1321);
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr1295);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_MYSTERYBUILDING);
                                                                                       if(_loc5_)
                                                                                       {
                                                                                       }
                                                                                       addr1305:
                                                                                       §§push(_loc4_);
                                                                                       if(_loc6_)
                                                                                       {
                                                                                       }
                                                                                       if(§§pop() === §§pop())
                                                                                       {
                                                                                          addr1326:
                                                                                          §§push(20);
                                                                                          if(!(_loc5_ && Boolean(param1)))
                                                                                          {
                                                                                             §§goto(addr1334);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(21);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        addr1171:
                                                                        §§push(_loc4_);
                                                                        if(!_loc5_)
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc6_ || Boolean(_loc3_))
                                                                              {
                                                                                 addr1182:
                                                                                 §§push(13);
                                                                                 if(_loc5_ && Boolean(_loc2_))
                                                                                 {
                                                                                    §§goto(addr1257);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr1318);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_ACADEMY);
                                                                              if(_loc6_ || Boolean(this))
                                                                              {
                                                                                 addr1200:
                                                                                 §§push(_loc4_);
                                                                                 if(_loc6_ || Boolean(_loc3_))
                                                                                 {
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(!(_loc5_ && Boolean(_loc3_)))
                                                                                       {
                                                                                          §§push(14);
                                                                                          if(!_loc5_)
                                                                                          {
                                                                                             addr1219:
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§goto(addr1318);
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_CINEMA);
                                                                                       if(_loc6_ || Boolean(_loc3_))
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr1305);
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr1246);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr1232);
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         addr1049:
                                                         if(§§pop() === §§pop())
                                                         {
                                                            if(!(_loc5_ && Boolean(this)))
                                                            {
                                                               §§goto(addr1057);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_BOULDER);
                                                            if(!_loc5_)
                                                            {
                                                               §§push(_loc4_);
                                                               if(!_loc5_)
                                                               {
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(_loc5_ && Boolean(_loc2_))
                                                                     {
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EVENT_SQUARE);
                                                                     if(_loc6_)
                                                                     {
                                                                        §§push(_loc4_);
                                                                        if(_loc6_ || Boolean(this))
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr1326);
                                                               }
                                                               §§goto(addr1246);
                                                            }
                                                            §§goto(addr1305);
                                                         }
                                                      }
                                                      §§push(_loc4_);
                                                      if(!_loc5_)
                                                      {
                                                         addr1265:
                                                         if(§§pop() === §§pop())
                                                         {
                                                            if(!_loc5_)
                                                            {
                                                               §§goto(addr1268);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr1318);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE);
                                                            if(!_loc5_)
                                                            {
                                                               §§push(_loc4_);
                                                               if(_loc5_ && Boolean(_loc2_))
                                                               {
                                                               }
                                                               §§goto(addr1305);
                                                            }
                                                            addr1324:
                                                            §§goto(addr1305);
                                                            §§push(_loc4_);
                                                         }
                                                      }
                                                      addr1284:
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc6_ || Boolean(_loc3_))
                                                         {
                                                            §§goto(addr1292);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr1318);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(ApplicationNotificationConstants.EVENTS_CHANGED);
                                                         if(_loc6_ || Boolean(param1))
                                                         {
                                                            §§goto(addr1305);
                                                         }
                                                         §§goto(addr1324);
                                                      }
                                                   }
                                                }
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc6_ || Boolean(this))
                                                   {
                                                      §§push(10);
                                                      if(!(_loc6_ || Boolean(this)))
                                                      {
                                                         §§goto(addr1271);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr1235);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_TOWNHALL);
                                                   if(_loc6_)
                                                   {
                                                      §§push(_loc4_);
                                                      if(!_loc5_)
                                                      {
                                                         if(§§pop() === §§pop())
                                                         {
                                                            if(!(_loc5_ && Boolean(_loc2_)))
                                                            {
                                                               §§push(11);
                                                               if(_loc6_ || Boolean(param1))
                                                               {
                                                                  §§goto(addr1137);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr1219);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr1268);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EMERGENCY);
                                                            if(_loc6_)
                                                            {
                                                            }
                                                            §§goto(addr1171);
                                                         }
                                                      }
                                                      §§goto(addr1232);
                                                   }
                                                   §§goto(addr1200);
                                                }
                                             }
                                             §§push(_loc4_);
                                             if(_loc6_ || Boolean(this))
                                             {
                                             }
                                          }
                                       }
                                       if(§§pop() === §§pop())
                                       {
                                          if(!_loc5_)
                                          {
                                             §§goto(addr1318);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr1324);
                                          §§push(ApplicationNotificationConstants.CONFIG_EVENTS_CHANGED);
                                       }
                                       §§goto(addr1326);
                                    }
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    §§push(7);
                                    if(_loc5_)
                                    {
                                       §§goto(addr1321);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr1182);
                                 }
                              }
                              else
                              {
                                 §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_NEEDSHOP);
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    §§push(_loc4_);
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr1049);
                                    }
                                    §§goto(addr1232);
                                 }
                              }
                           }
                           §§push(_loc4_);
                           if(_loc6_)
                           {
                              §§goto(addr1232);
                           }
                           §§goto(addr1265);
                        }
                        §§goto(addr1339);
                     }
                     §§goto(addr1150);
                  }
                  §§push(_loc4_);
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     addr1150:
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           §§goto(addr1158);
                        }
                        else
                        {
                           §§goto(addr1292);
                        }
                     }
                     else
                     {
                        §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_SECURITY_GRADE);
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§goto(addr1171);
                        }
                        §§goto(addr1324);
                     }
                     §§goto(addr1339);
                  }
                  §§goto(addr1284);
               }
               §§push(9);
               if(_loc5_)
               {
                  §§goto(addr1321);
               }
               addr1339:
               switch(§§pop())
               {
                  case 0:
                     break;
                  case 1:
                     §§push(_loc2_.billboardObjectVo);
                     if(!(_loc6_ || Boolean(this)))
                     {
                        addr402:
                        §§push(§§pop().isConnectedToStreet);
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           addr410:
                           if(§§pop())
                           {
                              if(_loc6_)
                              {
                                 this.showInfoLayer("decorationInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                                 if(_loc5_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§goto(addr654);
                              }
                              §§goto(addr806);
                           }
                           break;
                        }
                        addr585:
                        if(§§pop())
                        {
                           if(!_loc5_)
                           {
                              addr588:
                              this.showInfoLayer("academyInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                              if(_loc6_)
                              {
                              }
                           }
                        }
                        break;
                     }
                     §§push(§§pop().isConnectedToStreet);
                     if(_loc6_ || Boolean(param1))
                     {
                        if(§§pop())
                        {
                           if(!_loc6_)
                           {
                              addr360:
                              this.showInfoLayer("productionInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                              if(!(_loc5_ && Boolean(_loc3_)))
                              {
                                 addr377:
                                 break;
                              }
                              addr507:
                              break;
                           }
                           this.showInfoLayer("infrastructureBuildingInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                           if(_loc6_)
                           {
                              sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_MOVE,_loc2_.billboardObjectVo);
                              if(!_loc6_)
                              {
                                 addr456:
                                 this.showInfoLayer("needsInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                                 if(_loc6_)
                                 {
                                    sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_MOVE,(_loc2_ as ShopFieldObject).shopFieldObjectVo);
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       addr483:
                                       this.addNeedIcons(_loc2_);
                                       if(!_loc6_)
                                       {
                                          addr654:
                                          §§push(this._currentInfoLayer);
                                          if(_loc6_ || Boolean(this))
                                          {
                                             if(§§pop().styleName == "needsInfoLayer")
                                             {
                                                if(_loc6_ || Boolean(param1))
                                                {
                                                   addr680:
                                                   sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                                                   if(_loc6_)
                                                   {
                                                      sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,true);
                                                      if(!_loc5_)
                                                      {
                                                         addr694:
                                                         §§push(this._highlightObjectsProxy);
                                                         if(!(_loc5_ && Boolean(_loc2_)))
                                                         {
                                                            §§pop().resetHighlight();
                                                            if(!_loc6_)
                                                            {
                                                               addr827:
                                                               this.removeInfoLayer();
                                                               if(_loc6_)
                                                               {
                                                                  addr831:
                                                               }
                                                               break;
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr770:
                                                         §§push(this._highlightObjectsProxy);
                                                      }
                                                      §§pop().resetHighlight();
                                                      if(_loc5_ && Boolean(param1))
                                                      {
                                                      }
                                                      break;
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(this._currentInfoLayer);
                                                if(_loc6_)
                                                {
                                                }
                                                addr785:
                                                if(§§pop().styleName == "residentialInfoLayer")
                                                {
                                                   if(!(_loc5_ && Boolean(param1)))
                                                   {
                                                      addr795:
                                                      sendNotification(ApplicationNotificationConstants.HIDE_NEED_ICONS,false);
                                                      if(!_loc6_)
                                                      {
                                                         §§goto(addr827);
                                                      }
                                                   }
                                                   break;
                                                }
                                             }
                                             addr802:
                                             this.removeInfoLayer();
                                             if(_loc6_)
                                             {
                                             }
                                             break;
                                          }
                                          §§push(§§pop().styleName == "infrastructureBuildingInfoLayer");
                                          if(_loc6_ || Boolean(this))
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc6_ || Boolean(_loc2_))
                                                {
                                                   addr730:
                                                   §§pop();
                                                   if(!(_loc5_ && Boolean(this)))
                                                   {
                                                      §§push(this._currentInfoLayer);
                                                      if(_loc6_ || Boolean(_loc3_))
                                                      {
                                                         §§push(§§pop().styleName == "infrastructureDecorationInfoLayer");
                                                      }
                                                      §§goto(addr785);
                                                   }
                                                   §§goto(addr795);
                                                }
                                             }
                                          }
                                       }
                                    }
                                    addr806:
                                 }
                                 break;
                              }
                           }
                           addr780:
                           §§goto(addr802);
                        }
                        break;
                     }
                     if(§§pop())
                     {
                        if(_loc5_ && Boolean(param1))
                        {
                        }
                        §§goto(addr770);
                     }
                     else
                     {
                        §§push(this._currentInfoLayer);
                        if(_loc6_)
                        {
                           §§goto(addr785);
                        }
                        else
                        {
                           addr812:
                           if(§§pop())
                           {
                              if(!(_loc5_ && Boolean(_loc2_)))
                              {
                                 addr822:
                                 if(this._currentInfoLayer.styleName == "citySquareInfoLayer")
                                 {
                                    if(!_loc5_)
                                    {
                                       §§goto(addr827);
                                    }
                                    break;
                                 }
                              }
                           }
                        }
                        §§goto(addr831);
                     }
                     addr758:
                     sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_VISIBILITY_CHANGED,false);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        §§goto(addr770);
                     }
                     §§goto(addr780);
                  case 2:
                     this.showInfoLayer("infrastructureDecorationInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(_loc6_)
                     {
                        sendNotification(ApplicationNotificationConstants.GROUND_ITEM_BUFFGRID_MOVE,_loc2_.billboardObjectVo);
                        if(_loc6_)
                        {
                           break;
                        }
                     }
                     else
                     {
                        §§goto(addr588);
                     }
                     §§goto(addr780);
                  case 3:
                     §§push(_loc2_.billboardObjectVo);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(§§pop().isConnectedToStreet);
                        if(_loc6_)
                        {
                           if(§§pop())
                           {
                              if(!_loc5_)
                              {
                                 this.showInfoLayer("residentialInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                                 if(_loc5_ && Boolean(_loc3_))
                                 {
                                    addr526:
                                    break;
                                 }
                                 this.addNeedIcons(_loc2_);
                                 if(_loc5_ && Boolean(param1))
                                 {
                                    §§goto(addr456);
                                 }
                              }
                              §§goto(addr483);
                           }
                           break;
                        }
                        §§goto(addr654);
                     }
                     else
                     {
                        §§goto(addr402);
                     }
                  case 4:
                     §§push(_loc2_.billboardObjectVo);
                     if(_loc6_ || Boolean(this))
                     {
                        §§push(§§pop().isConnectedToStreet);
                        if(_loc6_ || Boolean(_loc2_))
                        {
                           if(§§pop())
                           {
                              if(!(_loc5_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr360);
                              }
                           }
                           §§goto(addr377);
                        }
                        §§goto(addr827);
                     }
                     else
                     {
                        addr582:
                        §§push(§§pop().isConnectedToStreet);
                        if(_loc6_)
                        {
                           §§goto(addr585);
                        }
                        §§goto(addr802);
                     }
                  case 5:
                     this.showInfoLayer("decorationInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(!_loc5_)
                     {
                        break;
                     }
                     §§goto(addr507);
                     break;
                  case 6:
                     §§push(_loc2_.billboardObjectVo);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§goto(addr402);
                     }
                     else
                     {
                        addr445:
                        §§push(§§pop().isConnectedToStreet);
                        if(_loc6_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 §§goto(addr456);
                              }
                              §§goto(addr795);
                           }
                           §§goto(addr456);
                        }
                        §§goto(addr758);
                     }
                  case 7:
                     this.showInfoLayer("expansionInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§goto(addr588);
                     break;
                  case 8:
                     §§push(_loc2_.billboardObjectVo);
                     if(_loc6_)
                     {
                        §§goto(addr445);
                     }
                     else
                     {
                        §§goto(addr582);
                     }
                  case 9:
                     this.showInfoLayer("boulderInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§goto(addr507);
                     }
                     else
                     {
                        §§goto(addr694);
                     }
                  case 10:
                     this.showInfoLayer("citySquareInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(_loc6_ || Boolean(param1))
                     {
                        §§goto(addr526);
                     }
                     else
                     {
                        §§goto(addr795);
                     }
                  case 11:
                     this.showInfoLayer("townHallInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        break;
                     }
                     §§goto(addr795);
                     break;
                  case 12:
                     this.showInfoLayer("emergencyInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        break;
                     }
                     addr633:
                     break;
                  case 13:
                     this.showInfoLayer("securityGradeInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(_loc6_)
                     {
                        break;
                     }
                     §§goto(addr802);
                     break;
                  case 14:
                     §§goto(addr582);
                     §§push(_loc2_.billboardObjectVo);
                  case 15:
                     this.showInfoLayer("cinemaInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(!_loc5_)
                     {
                        break;
                     }
                     §§goto(addr680);
                     break;
                  case 16:
                     this.showInfoLayer("scheduledDropInfoLayer",this._fieldInfoLayerProxy.getVoForView(_loc2_.billboardObjectVo) as FieldInfoLayerHeaderVo);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr633);
                     }
                     else
                     {
                        §§goto(addr654);
                     }
                  case 17:
                     break;
                  case 18:
                     §§push(this._currentInfoLayer);
                     if(_loc6_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§goto(addr654);
                           }
                           §§goto(addr780);
                        }
                        §§goto(addr802);
                     }
                     §§goto(addr822);
                  case 19:
                  case 20:
                     §§push(this._currentInfoLayer);
                     if(!_loc5_)
                     {
                        §§goto(addr812);
                     }
                     §§goto(addr822);
               }
               return;
               addr223:
            }
            §§push(_loc2_);
            if(!_loc5_)
            {
               §§push(§§pop());
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc6_ || Boolean(param1))
                     {
                        §§pop();
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(_loc2_.billboardObjectVo);
                           if(!_loc5_)
                           {
                              §§push(§§pop());
                              if(_loc5_)
                              {
                              }
                              addr182:
                              §§pop();
                              if(_loc5_ && Boolean(_loc3_))
                              {
                              }
                              §§goto(addr223);
                           }
                        }
                        §§goto(addr192);
                     }
                  }
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§goto(addr182);
                  }
               }
               §§goto(addr192);
            }
            §§goto(addr200);
         }
      }
      
      private function showInfoLayer(param1:String, param2:FieldInfoLayerHeaderVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            this.removeInfoLayer();
            if(!_loc4_)
            {
               if(param2)
               {
                  if(_loc3_)
                  {
                     §§push(this._currentInfoLayer);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(!§§pop())
                        {
                           if(_loc3_)
                           {
                              this._currentInfoLayer = new FieldInfoComponent();
                              if(_loc4_)
                              {
                              }
                              addr101:
                              §§push(this._currentInfoLayer);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 addr118:
                                 §§pop().visible = true;
                                 addr117:
                                 if(!_loc4_)
                                 {
                                    §§push(this._currentInfoLayer);
                                    if(!_loc4_)
                                    {
                                       addr125:
                                       §§pop().position = this._position;
                                       if(_loc4_ && _loc3_)
                                       {
                                       }
                                    }
                                 }
                                 addr135:
                                 §§push(this._currentInfoLayer);
                              }
                              §§pop().data = param2;
                           }
                           §§push(this._currentInfoLayer);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§pop().styleName = param1;
                              if(_loc3_)
                              {
                              }
                              §§goto(addr135);
                           }
                           addr95:
                           §§push(true);
                           if(!_loc4_)
                           {
                              §§pop().includeInLayout = §§pop();
                              if(!_loc4_)
                              {
                                 §§goto(addr101);
                              }
                              §§goto(addr135);
                           }
                           §§goto(addr118);
                        }
                     }
                     addr75:
                     if(!§§pop().parent)
                     {
                        if(_loc3_)
                        {
                           this.component.addElement(this._currentInfoLayer);
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§push(this._currentInfoLayer);
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr95);
                  }
                  §§goto(addr117);
               }
            }
            return;
         }
         §§push(this._currentInfoLayer);
         if(_loc3_ || _loc3_)
         {
            §§goto(addr75);
         }
         §§goto(addr125);
      }
      
      private function isoToStage(param1:BillboardObject) : Point
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:Point = null;
         var _loc2_:FieldInfoLayerProxy = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
         var _loc3_:FieldMediator = facade.retrieveMediator(FieldMediator.NAME) as FieldMediator;
         var _loc5_:Pt = IsoMath.isoToScreen(new Pt(param1.x + param1.width / 2,param1.y + param1.length / 2,_loc2_.isoView.currentZoom));
         _loc4_ = _loc3_.isoScene.container.localToGlobal(new Point(_loc5_.x,_loc5_.y));
         _loc4_.x = Math.round(_loc4_.x);
         if(_loc6_ || Boolean(param1))
         {
            _loc4_.y = Math.round(_loc4_.y);
         }
         return _loc4_;
      }
      
      private function removeInfoLayer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._currentInfoLayer);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr77);
            }
            if(§§pop().parent)
            {
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr77);
            }
            §§goto(addr74);
         }
         this.component.removeElement(this._currentInfoLayer);
         if(_loc1_ || Boolean(this))
         {
            addr74:
            this._currentInfoLayer = null;
            §§goto(addr77);
         }
         addr77:
         if(§§pop())
         {
            if(!(_loc2_ && _loc2_))
            {
               §§push(this._currentInfoLayer);
            }
         }
      }
      
      public function get component() : Group
      {
         return super.viewComponent as Group;
      }
      
      private function addNeedIcons(param1:BillboardObject) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = null;
         if(!_loc3_)
         {
            §§push(param1 is ShopFieldObject);
            if(!_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr46);
            }
            §§pop();
            if(_loc4_ || _loc3_)
            {
               addr46:
               if(!§§pop())
               {
               }
               return;
               §§push(param1 is ResidentialFieldObject);
            }
         }
         _loc2_ = new Object();
         if(!(_loc3_ && Boolean(param1)))
         {
            _loc2_.vo = param1.billboardObjectVo;
            if(_loc4_ || _loc3_)
            {
               _loc2_.rollOver = true;
               if(!_loc3_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.SHOW_NEED_ICONS,_loc2_);
               }
            }
         }
         §§goto(addr46);
      }
   }
}

