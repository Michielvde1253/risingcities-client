package net.bigpoint.cityrama.view.field
{
   import as3isolib.display.IsoView;
   import as3isolib.display.scene.IsoScene;
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import com.greensock.TweenMax;
   import com.greensock.easing.Expo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import mx.core.FlexGlobals;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.constants.ServerRestrictionConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.LayoutProxy;
   import net.bigpoint.cityrama.model.events.ExpansionSaleEventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.horizon.HorizonProxy;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionShapePointDTO;
   import net.bigpoint.cityrama.view.application.ui.components.MainView;
   import net.bigpoint.field3d.controlls.mousecontrol.MouseClickFieldControl;
   import net.bigpoint.field3d.controlls.mousecontrol.MouseDragFieldMoveControl;
   import net.bigpoint.field3d.controlls.mousecontrol.MouseWheelZoomControl;
   import net.bigpoint.particles.ParticleSystem;
   import net.bigpoint.particles.particle.ParticleEmitterDecorator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   import spark.core.SpriteVisualElement;
   
   public class FieldViewPortMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "FieldViewPortMediator";
      
      public static const FIELD_MIN_SIZE:Rectangle;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && FieldViewPortMediator))
      {
         NAME = "FieldViewPortMediator";
         if(!_loc1_)
         {
            FIELD_MIN_SIZE = new Rectangle(0,0,976,544);
         }
      }
      
      private var _view:IsoView;
      
      private var _layoutProxy:LayoutProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _configProxy:GameConfigProxy;
      
      private var _playfieldExpansionsProxy:PlayfieldExpansionsProxy;
      
      private var _expansionSaleProxy:ExpansionSaleEventProxy;
      
      private var _mouseWheelZoomControl:MouseWheelZoomControl;
      
      private var _mouseClickFieldControl:MouseClickFieldControl;
      
      private var _mouseDragFieldMoveControl:MouseDragFieldMoveControl;
      
      private var _capturePoint:Point;
      
      private var _isoScene:IsoScene;
      
      private var _particleSystem:ParticleSystem;
      
      private var _resourceMarker:Vector.<Sprite>;
      
      private var _expansionSaleMarker:Vector.<Sprite>;
      
      private var _animatedPan:Pt;
      
      private var _whiteSprite:Sprite;
      
      private var _blendOut:Boolean;
      
      private var _blendInComplete:Boolean;
      
      private var _motionLimitSprite:Sprite;
      
      private var _bmp:Bitmap;
      
      private var _pfGfxId:String;
      
      private var _playfieldAnimation:BitmapClip;
      
      private var _playfieldAnimationKillRequest:Boolean;
      
      public function FieldViewPortMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._capturePoint = new Point();
            if(_loc4_ || Boolean(param2))
            {
            }
            §§goto(addr43);
         }
         super(param1,param2);
         addr43:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this._layoutProxy = LayoutProxy(facade.retrieveProxy(LayoutProxy.NAME));
            if(!(_loc1_ && Boolean(this)))
            {
               this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
               if(_loc1_ && Boolean(this))
               {
               }
               addr73:
               this._playfieldExpansionsProxy = facade.retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
               if(_loc2_ || _loc2_)
               {
                  this._expansionSaleProxy = facade.retrieveProxy(ExpansionSaleEventProxy.NAME) as ExpansionSaleEventProxy;
                  if(_loc2_)
                  {
                     this._resourceMarker = new Vector.<Sprite>();
                     if(_loc1_)
                     {
                     }
                  }
                  this._expansionSaleMarker = new Vector.<Sprite>();
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               §§goto(addr135);
            }
            this.createView();
            if(_loc2_ || _loc2_)
            {
               §§goto(addr135);
            }
            addr135:
            this.createViewControls();
            return;
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         if(_loc2_ || Boolean(this))
         {
         }
         §§goto(addr73);
      }
      
      private function createView() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this._view = new IsoView();
            if(_loc1_ || _loc1_)
            {
               §§push(this._view);
               if(!_loc2_)
               {
                  §§push(true);
                  if(_loc1_)
                  {
                     §§pop().clipContent = §§pop();
                     if(_loc1_ || _loc2_)
                     {
                        §§push(this._view);
                        if(!_loc2_)
                        {
                           §§pop().setSize(FIELD_MIN_SIZE.width,FIELD_MIN_SIZE.height);
                           §§goto(addr163);
                        }
                        §§push(false);
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr94);
                     }
                  }
                  §§pop().limitRangeOfMotion = §§pop();
                  if(_loc1_)
                  {
                  }
                  §§goto(addr163);
               }
               §§goto(addr142);
            }
            §§goto(addr123);
            §§push(this._playfieldProxy);
         }
         §§push(this._view);
         if(_loc1_)
         {
            §§goto(addr94);
         }
         addr142:
         §§pop().centerOnPt(HorizionSettingsVo.centerPoint(this._playfieldProxy.config.gfxId),false);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr157);
         }
         addr163:
         if(_loc1_ || Boolean(this))
         {
            §§push(this._view);
            if(_loc1_ || _loc1_)
            {
            }
            addr94:
            §§pop().usePreciseValues = true;
            if(!_loc2_)
            {
               §§push(this._playfieldProxy);
               if(_loc1_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§pop();
                           if(_loc1_ || Boolean(this))
                           {
                           }
                           addr157:
                           sendNotification(ApplicationNotificationConstants.FIELD_VIEW_NEW,this._view);
                        }
                     }
                  }
                  addr125:
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr157);
               }
               addr123:
               §§goto(addr125);
               §§push(Boolean(§§pop().config));
            }
            §§push(this._view);
         }
      }
      
      private function createViewControls() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this._mouseWheelZoomControl = new MouseWheelZoomControl(this._view,this.backGroundLayer);
            if(_loc2_)
            {
            }
            §§goto(addr90);
         }
         this._mouseDragFieldMoveControl = new MouseDragFieldMoveControl(this._view,this.backGroundLayer);
         if(_loc1_ || _loc1_)
         {
            this._mouseClickFieldControl = new MouseClickFieldControl(this._view,this._view);
            if(_loc1_)
            {
               this._mouseClickFieldControl.addEventListener(MouseClickFieldControl.ON_FIELD_CLICK,this.onFieldClick);
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr90);
            }
         }
         this._mouseDragFieldMoveControl.flexLayer = this.parallelLayer;
         if(!_loc2_)
         {
            §§goto(addr90);
         }
         addr90:
         this._view.addEventListener(Event.ENTER_FRAME,this.onMouseMove);
      }
      
      private function onFieldClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            sendNotification(ApplicationNotificationConstants.FIELD_CLICK);
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr42);
         }
         sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE);
         addr42:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.LAYOUT_NEW_DIMENSIONS,ApplicationNotificationConstants.FIELD_GENERATED,OptionsMenuNavigationConstants.TOGGLE_ZOOM_IN,OptionsMenuNavigationConstants.TOGGLE_ZOOM_OUT,ApplicationNotificationConstants.PERFORMANCE_FRAMERATE_REPORT,ApplicationNotificationConstants.RENDER_TICK,ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_PLAYFIELD_RESOURCES,ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE_PLAYFIELD_RESOURCES,ApplicationNotificationConstants.ANIMATION_LAYER_ADD_PARTICLE,ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE,ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_IN,ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_OUT,ApplicationNotificationConstants.FIELD_PANTO,ApplicationNotificationConstants.FIELD_CENTER_ON_POINT,ApplicationNotificationConstants.FIELD_RESET,ApplicationNotificationConstants.ENABLE_USER_INTERACTION,ApplicationNotificationConstants.RENEW_EXPANSION_SALE_MARKER,ApplicationNotificationConstants.TIMESTAMP_SET
         ,ApplicationNotificationConstants.UPDATE_VIEWPORT,ApplicationNotificationConstants.ADD_SCREENSHOT_TO_FOREGROUND,ApplicationNotificationConstants.SHOW_PLAYFIELD_LOADING_ANIMATION,ApplicationNotificationConstants.HIDE_PLAYFIELD_LOADING_ANIMATION,ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         var _loc5_:ParticleEmitterDecorator = null;
         var _loc6_:ParticleEmitterDecorator = null;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:* = false;
         var _loc11_:FieldInfoLayerProxy = null;
         var _loc12_:ConfigGroundRestrictionDTO = null;
         var _loc13_:DisplayObject = null;
         var _loc14_:BitmapData = null;
         §§push(param1.getName());
         if(!(_loc17_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc15_:* = _loc2_;
         if(_loc18_ || _loc3_)
         {
            §§push(ApplicationNotificationConstants.LAYOUT_NEW_DIMENSIONS);
            if(_loc18_)
            {
               §§push(_loc15_);
               if(_loc18_ || Boolean(this))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc17_ && _loc2_))
                     {
                        §§push(0);
                        if(!(_loc18_ || _loc3_))
                        {
                           addr1280:
                        }
                     }
                     else
                     {
                        addr1023:
                        §§push(4);
                        if(!_loc18_)
                        {
                           addr1213:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.UPDATE_VIEWPORT);
                     if(_loc18_ || _loc3_)
                     {
                        §§push(_loc15_);
                        if(!_loc17_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc18_)
                              {
                                 §§push(1);
                                 if(_loc17_ && _loc3_)
                                 {
                                    addr1156:
                                 }
                              }
                              else
                              {
                                 addr1416:
                                 §§push(21);
                                 if(_loc18_ || Boolean(param1))
                                 {
                                    addr1431:
                                 }
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.FIELD_GENERATED);
                              if(_loc18_ || _loc3_)
                              {
                              }
                              addr1400:
                              §§push(_loc15_);
                              if(_loc18_ || Boolean(param1))
                              {
                                 addr1408:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc17_ && Boolean(this)))
                                    {
                                       §§goto(addr1416);
                                    }
                                 }
                                 else
                                 {
                                    addr1434:
                                    §§push(ApplicationNotificationConstants.HIDE_PLAYFIELD_LOADING_ANIMATION);
                                    §§push(_loc15_);
                                 }
                              }
                              if(§§pop() !== §§pop())
                              {
                                 §§push(23);
                              }
                           }
                        }
                        addr1068:
                        if(§§pop() === §§pop())
                        {
                           if(!_loc17_)
                           {
                              §§push(6);
                              if(!_loc18_)
                              {
                                 addr1256:
                              }
                           }
                           else
                           {
                              addr1277:
                              §§push(15);
                              if(_loc18_)
                              {
                                 §§goto(addr1280);
                              }
                              else
                              {
                                 addr1347:
                              }
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_PLAYFIELD_RESOURCES);
                           if(_loc18_ || _loc2_)
                           {
                              §§push(_loc15_);
                              if(!(_loc17_ && _loc2_))
                              {
                                 addr1092:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc18_ || _loc3_)
                                    {
                                       addr1100:
                                       §§push(7);
                                       if(_loc17_)
                                       {
                                          addr1242:
                                       }
                                    }
                                    else
                                    {
                                       addr1344:
                                       §§push(18);
                                       if(!_loc17_)
                                       {
                                          §§goto(addr1347);
                                       }
                                       else
                                       {
                                          §§goto(addr1431);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE_PLAYFIELD_RESOURCES);
                                    if(_loc18_ || _loc3_)
                                    {
                                       §§push(_loc15_);
                                       if(!(_loc17_ && Boolean(param1)))
                                       {
                                          addr1121:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc18_)
                                             {
                                                §§push(8);
                                                if(_loc17_ && _loc2_)
                                                {
                                                   addr1444:
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr1277);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ApplicationNotificationConstants.RENEW_EXPANSION_SALE_MARKER);
                                             if(!_loc17_)
                                             {
                                                §§push(_loc15_);
                                                if(_loc18_)
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!(_loc17_ && Boolean(this)))
                                                      {
                                                         §§push(9);
                                                         if(!(_loc17_ && Boolean(this)))
                                                         {
                                                            §§goto(addr1156);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr1444);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr1392:
                                                         §§push(20);
                                                         if(_loc17_)
                                                         {
                                                            §§goto(addr1431);
                                                         }
                                                         else
                                                         {
                                                            addr1395:
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ApplicationNotificationConstants.TIMESTAMP_SET);
                                                      if(_loc18_)
                                                      {
                                                         §§push(_loc15_);
                                                         if(_loc18_ || _loc2_)
                                                         {
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!_loc17_)
                                                               {
                                                                  §§push(10);
                                                                  if(_loc17_ && _loc3_)
                                                                  {
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  addr1234:
                                                                  §§push(13);
                                                                  if(!(_loc18_ || _loc3_))
                                                                  {
                                                                     addr1304:
                                                                  }
                                                               }
                                                               §§goto(addr1242);
                                                            }
                                                            else
                                                            {
                                                               §§push(ApplicationNotificationConstants.PLAYER_UNLOCKED_FEATURES_CHANGED);
                                                               if(_loc18_)
                                                               {
                                                                  §§push(_loc15_);
                                                                  if(!_loc17_)
                                                                  {
                                                                     addr1188:
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(!_loc17_)
                                                                        {
                                                                           addr1191:
                                                                           §§push(11);
                                                                           if(_loc17_)
                                                                           {
                                                                              §§goto(addr1242);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           addr1320:
                                                                           §§push(17);
                                                                           if(_loc17_ && _loc3_)
                                                                           {
                                                                              addr1376:
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(ApplicationNotificationConstants.ANIMATION_LAYER_ADD_PARTICLE);
                                                                        if(_loc17_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr1274:
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!_loc17_)
                                                                     {
                                                                        §§goto(addr1277);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr1320);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(ApplicationNotificationConstants.FIELD_RESET);
                                                                     if(!(_loc17_ && _loc3_))
                                                                     {
                                                                        addr1290:
                                                                        §§push(_loc15_);
                                                                        if(_loc18_)
                                                                        {
                                                                           addr1293:
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc18_)
                                                                              {
                                                                                 §§push(16);
                                                                                 if(_loc18_ || _loc3_)
                                                                                 {
                                                                                    §§goto(addr1304);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr1320);
                                                                              }
                                                                              §§goto(addr1376);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(ApplicationNotificationConstants.ENABLE_USER_INTERACTION);
                                                                              if(!_loc17_)
                                                                              {
                                                                                 addr1309:
                                                                                 §§push(_loc15_);
                                                                                 if(_loc17_)
                                                                                 {
                                                                                 }
                                                                                 addr1384:
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(!(_loc17_ && _loc2_))
                                                                                    {
                                                                                       §§goto(addr1392);
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(ApplicationNotificationConstants.SHOW_PLAYFIELD_LOADING_ANIMATION);
                                                                                    if(!_loc17_)
                                                                                    {
                                                                                       §§goto(addr1400);
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr1434);
                                                                  }
                                                               }
                                                               addr1381:
                                                               §§push(_loc15_);
                                                               if(!_loc17_)
                                                               {
                                                                  §§goto(addr1384);
                                                               }
                                                               §§goto(addr1400);
                                                            }
                                                         }
                                                         §§goto(addr1408);
                                                      }
                                                   }
                                                }
                                                addr1250:
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc18_)
                                                   {
                                                      addr1253:
                                                      §§push(14);
                                                      if(!_loc17_)
                                                      {
                                                         §§goto(addr1256);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr1277);
                                                   }
                                                   §§goto(addr1280);
                                                }
                                                else
                                                {
                                                   §§push(ApplicationNotificationConstants.FIELD_CENTER_ON_POINT);
                                                   if(!(_loc17_ && _loc3_))
                                                   {
                                                      addr1266:
                                                      §§push(_loc15_);
                                                      if(_loc18_ || _loc2_)
                                                      {
                                                         §§goto(addr1274);
                                                      }
                                                      §§goto(addr1400);
                                                   }
                                                }
                                             }
                                             addr1352:
                                             §§push(_loc15_);
                                             if(_loc17_ && _loc3_)
                                             {
                                             }
                                             §§goto(addr1408);
                                          }
                                       }
                                       addr1360:
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc18_ || Boolean(param1))
                                          {
                                             §§push(19);
                                             if(!(_loc17_ && Boolean(param1)))
                                             {
                                                §§goto(addr1376);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(ApplicationNotificationConstants.ADD_SCREENSHOT_TO_FOREGROUND);
                                          if(_loc18_)
                                          {
                                             §§goto(addr1381);
                                          }
                                          §§goto(addr1400);
                                       }
                                    }
                                    addr1247:
                                    §§push(_loc15_);
                                    if(!_loc17_)
                                    {
                                       §§goto(addr1250);
                                    }
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc17_ && Boolean(this)))
                                 {
                                    §§goto(addr1320);
                                 }
                                 else
                                 {
                                    §§goto(addr1392);
                                 }
                              }
                              else
                              {
                                 §§push(ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_IN);
                                 if(!(_loc17_ && Boolean(this)))
                                 {
                                    §§push(_loc15_);
                                    if(!_loc17_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!_loc17_)
                                          {
                                             §§goto(addr1344);
                                          }
                                          else
                                          {
                                             §§goto(addr1416);
                                          }
                                       }
                                       else
                                       {
                                          §§push(ApplicationNotificationConstants.ANIMATION_WHITE_BLEND_OUT);
                                          if(!_loc17_)
                                          {
                                             §§goto(addr1352);
                                          }
                                          §§goto(addr1400);
                                       }
                                    }
                                    §§goto(addr1408);
                                 }
                                 §§goto(addr1381);
                              }
                           }
                           §§push(_loc15_);
                           if(_loc18_ || _loc3_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc17_)
                                 {
                                    §§push(12);
                                    if(_loc18_)
                                    {
                                       §§goto(addr1213);
                                    }
                                    else
                                    {
                                       §§goto(addr1376);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr1416);
                                 }
                              }
                              else
                              {
                                 §§push(ApplicationNotificationConstants.ANIMATION_LAYER_REMOVE_PARTICLE);
                                 if(_loc18_)
                                 {
                                    §§push(_loc15_);
                                    if(_loc17_ && Boolean(param1))
                                    {
                                    }
                                    §§goto(addr1293);
                                 }
                                 §§goto(addr1290);
                              }
                           }
                           §§goto(addr1408);
                        }
                     }
                     addr1007:
                     §§push(_loc15_);
                     if(_loc18_ || _loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc17_ && Boolean(this)))
                           {
                              §§goto(addr1023);
                           }
                           else
                           {
                              §§goto(addr1191);
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.RENDER_TICK);
                           if(_loc18_)
                           {
                              §§push(_loc15_);
                              if(!(_loc17_ && Boolean(this)))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc18_ || _loc2_)
                                    {
                                       §§push(5);
                                       if(!(_loc18_ || Boolean(this)))
                                       {
                                          §§goto(addr1395);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr1100);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ApplicationNotificationConstants.PERFORMANCE_FRAMERATE_REPORT);
                                    if(_loc18_)
                                    {
                                       §§push(_loc15_);
                                       if(_loc18_ || Boolean(this))
                                       {
                                          §§goto(addr1068);
                                       }
                                       §§goto(addr1121);
                                    }
                                    §§goto(addr1266);
                                 }
                              }
                           }
                           §§goto(addr1400);
                        }
                     }
                     §§goto(addr1188);
                  }
                  §§goto(addr1449);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc18_ || _loc2_)
                  {
                     §§goto(addr1234);
                  }
                  else
                  {
                     §§goto(addr1253);
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.FIELD_PANTO);
                  if(!_loc17_)
                  {
                     §§goto(addr1247);
                  }
                  §§goto(addr1309);
               }
               §§goto(addr1449);
            }
            §§push(_loc15_);
            if(_loc18_ || Boolean(this))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc18_ || _loc3_)
                  {
                     §§push(2);
                     if(_loc17_)
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr1392);
                  }
               }
               else
               {
                  §§push(OptionsMenuNavigationConstants.TOGGLE_ZOOM_OUT);
                  if(_loc18_)
                  {
                     §§push(_loc15_);
                     if(_loc18_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc17_)
                           {
                              §§push(3);
                              if(_loc18_ || _loc3_)
                              {
                              }
                           }
                           else
                           {
                              §§goto(addr1392);
                           }
                        }
                        else
                        {
                           §§push(OptionsMenuNavigationConstants.TOGGLE_ZOOM_IN);
                           if(!_loc17_)
                           {
                              §§goto(addr1007);
                           }
                           §§goto(addr1290);
                        }
                     }
                     §§goto(addr1360);
                  }
                  §§goto(addr1434);
               }
               §§goto(addr1449);
            }
            §§goto(addr1092);
         }
         §§push(22);
         if(_loc18_ || Boolean(param1))
         {
            §§goto(addr1444);
         }
         addr1449:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(this._view);
                  if(!(_loc17_ && Boolean(param1)))
                  {
                     §§pop().setSize(this._layoutProxy.width,this._layoutProxy.height);
                     if(!_loc17_)
                     {
                        §§push(this._mouseDragFieldMoveControl);
                        if(!(_loc17_ && Boolean(this)))
                        {
                           §§pop().showPosition(new Pt(this._view.currentX,this._view.currentY));
                           if(!(_loc17_ && Boolean(param1)))
                           {
                              break loop0;
                           }
                           addr202:
                           break loop0;
                        }
                     }
                     else
                     {
                        addr123:
                        §§push(this._view);
                     }
                     addr256:
                     §§pop().toggleBetterPerformance(_loc3_);
                     if(!(_loc17_ && _loc3_))
                     {
                        break loop0;
                     }
                     addr491:
                     break loop0;
                  }
                  §§pop().addScene(param1.getBody() as IsoScene);
                  if(_loc18_ || Boolean(param1))
                  {
                     addr137:
                     this._isoScene = param1.getBody() as IsoScene;
                     if(_loc17_ && _loc2_)
                     {
                     }
                     break loop0;
                  }
                  this.fieldLayer.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
                  if(!(_loc17_ && _loc3_))
                  {
                     this.fieldLayer.addChild(this._view);
                     if(!(_loc17_ && _loc3_))
                     {
                        _loc11_ = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
                        _loc11_.isoView = this._view;
                        addr188:
                        break loop0;
                     }
                  }
                  else
                  {
                     addr245:
                     this._mouseWheelZoomControl.toggleBetterPerformance(_loc3_);
                     if(!(_loc18_ || _loc2_))
                     {
                        addr515:
                        _loc5_ = param1.getBody() as ParticleEmitterDecorator;
                        if(_loc18_ || Boolean(param1))
                        {
                           §§push(this._particleSystem);
                           if(!(_loc17_ && Boolean(param1)))
                           {
                              §§pop().addEmitter(_loc5_);
                              if(!(_loc17_ && _loc3_))
                              {
                                 break loop0;
                              }
                           }
                           else
                           {
                              addr550:
                              if(§§pop() != null)
                              {
                                 _loc6_ = param1.getBody() as ParticleEmitterDecorator;
                                 if(_loc18_ || _loc3_)
                                 {
                                    this._particleSystem.removeEmitter(_loc6_);
                                    if(!_loc17_)
                                    {
                                       break loop0;
                                    }
                                 }
                                 addr679:
                                 this._view.currentZoom = _loc9_;
                                 addr677:
                                 if(_loc18_ || Boolean(param1))
                                 {
                                    this._mouseDragFieldMoveControl.showPosition(new Pt(_loc7_,_loc8_));
                                    if(_loc17_ && Boolean(this))
                                    {
                                       break;
                                    }
                                 }
                                 break loop0;
                              }
                           }
                        }
                        break loop0;
                     }
                     §§goto(addr256);
                     §§push(this._mouseDragFieldMoveControl);
                  }
                  §§goto(addr491);
               case 1:
                  this.setMovementBounds();
                  if(!(_loc17_ && Boolean(param1)))
                  {
                     break loop0;
                  }
                  §§goto(addr137);
                  break;
               case 2:
                  if(param1.getBody())
                  {
                     if(_loc18_ || Boolean(param1))
                     {
                        §§goto(addr123);
                     }
                     break loop0;
                  }
                  §§goto(addr188);
               case 3:
                  §§push(this._mouseWheelZoomControl);
                  if(_loc17_ && _loc2_)
                  {
                     addr213:
                     §§pop().zoomIn();
                     if(!(_loc17_ && _loc2_))
                     {
                        break loop0;
                     }
                     addr396:
                     break loop0;
                  }
                  §§pop().zoomOut();
                  if(!_loc18_)
                  {
                     addr469:
                     this._resourceMarker.length = 0;
                     if(_loc18_ || Boolean(this))
                     {
                        addr480:
                     }
                     break loop0;
                  }
                  §§goto(addr202);
                  break;
               case 4:
                  §§push(this._mouseWheelZoomControl);
                  if(!(_loc17_ && Boolean(this)))
                  {
                     §§goto(addr213);
                  }
                  else
                  {
                     §§goto(addr245);
                  }
               case 5:
                  if(this._isoScene)
                  {
                     if(!(_loc18_ || Boolean(this)))
                     {
                        §§goto(addr515);
                     }
                  }
                  break loop0;
               case 6:
                  _loc3_ = param1.getBody() as Boolean;
                  if(_loc18_)
                  {
                     §§goto(addr245);
                  }
                  else
                  {
                     §§goto(addr480);
                  }
               case 7:
                  §§push(0);
                  if(_loc18_)
                  {
                     _loc15_ = §§pop();
                     if(!_loc17_)
                     {
                        var _loc16_:* = this._configProxy.config.restrictions;
                        loop2:
                        while(true)
                        {
                           §§push(§§hasnext(_loc16_,_loc15_));
                           if(!_loc17_)
                           {
                              if(§§pop())
                              {
                                 _loc12_ = §§nextvalue(_loc15_,_loc16_);
                                 if(_loc12_.playfieldId == this._playfieldProxy.config.id)
                                 {
                                    if(_loc18_ || Boolean(param1))
                                    {
                                       §§push(_loc12_.groundType);
                                       if(!_loc17_)
                                       {
                                          §§push(ServerRestrictionConstants.CLAYPIT);
                                          if(_loc18_ || _loc2_)
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc18_ || Boolean(this))
                                             {
                                                addr357:
                                                §§push(§§pop());
                                                if(!(_loc17_ && Boolean(param1)))
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(!(_loc17_ && _loc2_))
                                                      {
                                                         §§pop();
                                                         if(!_loc18_)
                                                         {
                                                            continue;
                                                         }
                                                         §§push(_loc12_.groundType);
                                                         if(!_loc17_)
                                                         {
                                                            §§push(ServerRestrictionConstants.SPRING);
                                                            if(_loc17_ && Boolean(param1))
                                                            {
                                                            }
                                                            addr373:
                                                            if(§§pop() != §§pop())
                                                            {
                                                               continue;
                                                            }
                                                            if(!_loc18_)
                                                            {
                                                               continue;
                                                            }
                                                         }
                                                      }
                                                      addr360:
                                                      §§pop();
                                                      if(!(_loc17_ && Boolean(this)))
                                                      {
                                                         §§push(_loc12_.groundType);
                                                      }
                                                   }
                                                }
                                                if(!§§pop())
                                                {
                                                   if(!_loc17_)
                                                   {
                                                      §§goto(addr360);
                                                   }
                                                }
                                                §§goto(addr373);
                                             }
                                             addr356:
                                             §§goto(addr357);
                                             §§push(§§pop());
                                          }
                                          §§push(§§pop() == §§pop());
                                          if(!_loc17_)
                                          {
                                             §§goto(addr356);
                                          }
                                       }
                                       §§goto(addr373);
                                       §§push(ServerRestrictionConstants.FISHINGGROUND);
                                    }
                                    this.addResourceInfo(_loc12_);
                                 }
                                 continue;
                              }
                              if(!_loc17_)
                              {
                                 if(!(_loc17_ && _loc2_))
                                 {
                                    if(_loc18_)
                                    {
                                       §§goto(addr396);
                                    }
                                    else
                                    {
                                       §§goto(addr491);
                                    }
                                 }
                                 else
                                 {
                                    addr404:
                                    _loc16_ = this._resourceMarker;
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc16_,_loc15_));
                                       break loop2;
                                    }
                                 }
                              }
                           }
                           break;
                        }
                        while(true)
                        {
                           if(!§§pop())
                           {
                              §§goto(addr465);
                           }
                           else
                           {
                              _loc13_ = §§nextvalue(_loc15_,_loc16_);
                              if(_loc18_ || Boolean(param1))
                              {
                                 §§push(this._view);
                                 if(!(_loc17_ && Boolean(param1)))
                                 {
                                    if(!§§pop().foregroundContainer.contains(_loc13_))
                                    {
                                       continue;
                                    }
                                    if(_loc17_ && Boolean(param1))
                                    {
                                       continue;
                                    }
                                 }
                                 addr446:
                                 _loc4_ = int(§§pop().foregroundContainer.getChildIndex(_loc13_));
                                 if(!(_loc17_ && _loc3_))
                                 {
                                    addr460:
                                    this._view.foregroundContainer.removeChildAt(_loc4_);
                                 }
                                 continue;
                              }
                              §§push(this._view);
                              if(!_loc17_)
                              {
                                 §§goto(addr446);
                              }
                              §§goto(addr460);
                           }
                        }
                     }
                  }
                  else
                  {
                     addr401:
                     _loc15_ = §§pop();
                     if(!_loc17_)
                     {
                        §§goto(addr404);
                     }
                  }
                  if(_loc17_)
                  {
                     addr504:
                     this._particleSystem = new ParticleSystem();
                     if(_loc18_ || Boolean(param1))
                     {
                        §§goto(addr515);
                     }
                     break loop0;
                  }
                  §§goto(addr469);
                  break;
               case 8:
                  §§push(0);
                  if(_loc18_)
                  {
                     §§goto(addr401);
                     break;
                  }
                  continue;
               case 9:
               case 10:
               case 11:
                  this.renewExpansionSaleMarker();
                  if(!(_loc17_ && _loc3_))
                  {
                     §§goto(addr491);
                  }
                  break loop0;
               case 12:
                  if(this._particleSystem == null)
                  {
                     if(_loc18_ || Boolean(param1))
                     {
                        §§goto(addr504);
                     }
                  }
                  §§goto(addr515);
               case 13:
                  §§goto(addr550);
                  §§push(this._particleSystem);
               case 14:
                  this.animatedPanTo(Point(param1.getBody()));
                  if(!_loc17_)
                  {
                     break loop0;
                  }
                  addr670:
                  §§push(this._view);
                  if(!_loc17_)
                  {
                     addr674:
                     §§pop().reset();
                     if(!_loc18_)
                     {
                        addr724:
                        break loop0;
                     }
                     §§goto(addr677);
                  }
                  §§goto(addr679);
                  break;
               case 15:
                  §§push(this._view);
                  if(_loc18_)
                  {
                     §§pop().centerOnPt(param1.getBody() as Pt,false);
                     if(_loc17_)
                     {
                        addr863:
                        break loop0;
                     }
                     this._mouseWheelZoomControl.adjustField();
                     if(!(_loc17_ && _loc2_))
                     {
                        break loop0;
                     }
                  }
                  else
                  {
                     addr612:
                     §§push(§§pop().currentX);
                     if(_loc18_)
                     {
                        §§push(§§pop());
                        if(!(_loc17_ && Boolean(param1)))
                        {
                           _loc7_ = §§pop();
                           if(!(_loc17_ && Boolean(param1)))
                           {
                              §§push(this._view);
                              if(_loc18_ || Boolean(this))
                              {
                                 §§push(§§pop().currentY);
                                 if(!_loc17_)
                                 {
                                    §§push(§§pop());
                                    if(_loc18_ || Boolean(this))
                                    {
                                    }
                                 }
                              }
                              §§goto(addr679);
                           }
                           §§goto(addr670);
                        }
                        _loc8_ = §§pop();
                        if(!_loc18_)
                        {
                           addr773:
                           _loc14_ = new BitmapData(viewComponent.width,viewComponent.height,true,0);
                           _loc14_.lock();
                           if(!(_loc17_ && Boolean(param1)))
                           {
                              _loc14_.draw(viewComponent as MainView);
                              if(_loc18_ || _loc2_)
                              {
                                 _loc14_.unlock();
                                 if(!(_loc17_ && Boolean(param1)))
                                 {
                                    this._bmp = new Bitmap(_loc14_);
                                    if(_loc18_ || Boolean(this))
                                    {
                                       TweenMax.to(this._bmp,1,{"colorTransform":{
                                          "tint":0,
                                          "tintAmount":0.6
                                       }});
                                       if(_loc17_)
                                       {
                                       }
                                    }
                                    addr877:
                                    this.createPlayfieldAnimation();
                                    if(!(_loc17_ && _loc2_))
                                    {
                                       addr886:
                                       break loop0;
                                    }
                                 }
                                 addr851:
                                 §§goto(addr863);
                              }
                              this.animationLayer.addChild(this._bmp);
                              if(_loc18_ || Boolean(param1))
                              {
                                 §§goto(addr851);
                              }
                              else
                              {
                                 §§goto(addr877);
                              }
                           }
                           break loop0;
                        }
                        §§push(this._view);
                        if(!(_loc17_ && Boolean(this)))
                        {
                           §§push(§§pop().currentZoom);
                           if(_loc18_)
                           {
                           }
                           addr667:
                           _loc9_ = §§pop();
                           if(!_loc17_)
                           {
                              §§goto(addr670);
                           }
                           break;
                        }
                        §§goto(addr674);
                     }
                     §§goto(addr667);
                     §§push(§§pop());
                  }
                  §§goto(addr724);
               case 16:
                  §§push(this._view);
                  if(!_loc17_)
                  {
                     §§goto(addr612);
                  }
                  §§goto(addr679);
               case 17:
                  this.enableMainView = Boolean(param1.getBody());
                  if(_loc17_ && _loc2_)
                  {
                     break;
                  }
                  §§goto(addr724);
                  break;
               case 18:
                  this.blendInWhiteLayer();
                  if(!(_loc17_ && Boolean(this)))
                  {
                     break loop0;
                  }
                  addr858:
                  this.animationLayer.removeChild(this._bmp);
                  §§goto(addr863);
                  break;
               case 19:
                  this._blendOut = true;
                  if(!(_loc17_ && _loc2_))
                  {
                     this.blendOutWhiteLayer();
                     if(!(_loc17_ && _loc2_))
                     {
                        break;
                     }
                  }
                  else
                  {
                     §§goto(addr858);
                  }
                  §§goto(addr863);
               case 20:
                  §§push(Boolean(param1.getBody()));
                  if(_loc18_)
                  {
                     _loc10_ = §§pop();
                     §§push(_loc10_);
                  }
                  if(§§pop())
                  {
                     if(_loc18_ || _loc3_)
                     {
                        §§goto(addr773);
                     }
                  }
                  else if(this._bmp != null)
                  {
                     if(_loc18_)
                     {
                        §§goto(addr858);
                     }
                  }
                  §§goto(addr863);
               case 21:
                  this._pfGfxId = param1.getBody().toString();
                  if(_loc18_ || _loc2_)
                  {
                     §§goto(addr877);
                  }
                  §§goto(addr886);
               case 22:
                  this.killPlayfieldAnimation();
                  §§goto(addr773);
            }
            break;
         }
      }
      
      private function createPlayfieldAnimation() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(this._playfieldAnimationKillRequest)
            {
               if(_loc2_)
               {
               }
               §§goto(addr30);
            }
            var _loc1_:* = this._pfGfxId;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§push("100");
               if(_loc2_)
               {
                  §§push(_loc1_);
                  if(_loc2_ || _loc2_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(1);
                           if(!(_loc2_ || Boolean(this)))
                           {
                              addr205:
                           }
                        }
                        else
                        {
                           addr174:
                           §§push(2);
                           if(_loc3_)
                           {
                              addr217:
                           }
                        }
                     }
                     else
                     {
                        §§push("101");
                        if(!_loc3_)
                        {
                           §§push(_loc1_);
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§goto(addr174);
                                 }
                              }
                              else
                              {
                                 §§push("102");
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(_loc1_);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§push("103");
                                       }
                                    }
                                 }
                              }
                              addr209:
                              §§push(4);
                              if(_loc2_ || _loc3_)
                              {
                                 §§goto(addr217);
                              }
                           }
                        }
                     }
                     §§goto(addr219);
                  }
                  §§goto(addr208);
               }
               addr208:
               if(§§pop() === §§pop())
               {
                  §§goto(addr209);
               }
               else
               {
                  §§push(0);
               }
               addr219:
               switch(§§pop())
               {
                  case 2:
                     this._playfieldAnimation = new BitmapClip(new playfield_loading_animation_101(),"playfieldloadring" + this._pfGfxId,12,false);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        addr223:
                        §§push(this._playfieldAnimation);
                        if(_loc2_)
                        {
                           §§pop().stop();
                           if(_loc2_)
                           {
                              addr230:
                              §§push(this._playfieldAnimation);
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(FlexGlobals.topLevelApplication.stage.stageWidth / 2);
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§pop().x = §§pop();
                                    if(_loc2_ || _loc2_)
                                    {
                                    }
                                    addr298:
                                    this.animationLayer.addChild(this._playfieldAnimation);
                                    if(_loc2_ || Boolean(this))
                                    {
                                       addr312:
                                       this._playfieldAnimation.play();
                                    }
                                    break;
                                 }
                                 addr275:
                                 §§pop().y = §§pop();
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§push(this._playfieldAnimation);
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr312);
                                 }
                                 break;
                              }
                           }
                        }
                        §§pop().fps = 12;
                        if(!_loc3_)
                        {
                           §§goto(addr298);
                        }
                        break;
                     }
                     addr260:
                     §§push(this._playfieldAnimation);
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§goto(addr275);
                        §§push(FlexGlobals.topLevelApplication.stage.stageHeight / 2);
                     }
                     §§goto(addr312);
                  case 3:
                     this._playfieldAnimation = new BitmapClip(new playfield_loading_animation_102(),"playfieldloadring" + this._pfGfxId,12,false);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        §§goto(addr223);
                     }
                     §§goto(addr230);
                  case 4:
                     this._playfieldAnimation = new BitmapClip(new playfield_loading_animation_103(),"playfieldloadring" + this._pfGfxId,12,false);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr223);
                  default:
                     this._playfieldAnimation = new BitmapClip(new playfield_loading_animation_100(),"playfieldloadring" + this._pfGfxId,12,false);
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr223);
                     }
                     §§goto(addr260);
               }
               return;
               §§push(_loc1_);
            }
            §§push(3);
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr205);
            }
            §§goto(addr219);
            addr31:
         }
         this._playfieldAnimationKillRequest = false;
         if(_loc2_)
         {
            addr30:
            return;
         }
         §§goto(addr31);
      }
      
      private function killPlayfieldAnimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._playfieldAnimationKillRequest = true;
            if(_loc2_)
            {
               §§push(this._playfieldAnimation);
               if(_loc2_)
               {
                  if(§§pop() != null)
                  {
                     if(!(_loc1_ && _loc1_))
                     {
                        this._playfieldAnimationKillRequest = false;
                        if(_loc2_)
                        {
                           §§push(this._playfieldAnimation);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§pop().removeAfterPlay = true;
                              if(_loc1_ && Boolean(this))
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr91);
               }
               addr73:
               §§pop().stop();
               if(!(_loc1_ && _loc2_))
               {
                  this.animationLayer.removeChild(this._playfieldAnimation);
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr91);
            }
            this._playfieldAnimation = null;
            addr91:
            return;
         }
         §§goto(addr73);
         §§push(this._playfieldAnimation);
      }
      
      private function setMovementBounds() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._motionLimitSprite != null)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this._view);
                  if(!_loc2_)
                  {
                     §§pop().backgroundContainer.removeChild(this._motionLimitSprite);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     this._motionLimitSprite.graphics.drawRect(this.horizonProxy.horizonSettings.offsetPoint.x,this.horizonProxy.horizonSettings.offsetPoint.y,this.maxWidthMotionLimit,this.maxHeightMotionLimit);
                     addr85:
                     if(_loc1_ || _loc1_)
                     {
                        addr117:
                        this._motionLimitSprite.graphics.endFill();
                     }
                  }
                  addr61:
                  §§pop().backgroundContainer.addChild(this._motionLimitSprite);
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr117);
               }
               §§goto(addr121);
            }
            this._motionLimitSprite = new Sprite();
            if(_loc1_)
            {
               §§goto(addr61);
               §§push(this._view);
            }
            addr121:
            return;
         }
         this._motionLimitSprite.graphics.beginFill(65535,0);
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr85);
         }
         §§goto(addr117);
      }
      
      private function blendInWhiteLayer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._whiteSprite == null);
            if(!_loc2_)
            {
               §§push(!§§pop());
               if(_loc1_ || _loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§goto(addr47);
            }
            §§pop();
            if(!(_loc2_ && Boolean(this)))
            {
               addr47:
               if(§§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     this.animationLayer.removeChild(this._whiteSprite);
                     if(_loc2_)
                     {
                     }
                  }
                  addr120:
                  this._whiteSprite.alpha = 0;
                  if(_loc1_)
                  {
                     this.animationLayer.addChild(this._whiteSprite);
                     if(_loc1_)
                     {
                     }
                     addr150:
                     TweenMax.to(this._whiteSprite,0.28,{
                        "alpha":1,
                        "onComplete":this.onCompleteWhiteBlend
                     });
                     §§goto(addr161);
                  }
                  this._blendOut = false;
                  if(!_loc2_)
                  {
                     §§goto(addr145);
                  }
                  §§goto(addr150);
               }
               this._whiteSprite = new Sprite();
               if(!(_loc2_ && _loc1_))
               {
                  this._whiteSprite.graphics.beginFill(16777215,1);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr145);
               }
               this._whiteSprite.graphics.drawRect(0,0,this._view.stage.stageWidth,this._view.stage.stageHeight);
               if(_loc1_ || _loc2_)
               {
               }
               addr145:
               this._blendInComplete = false;
               if(_loc1_)
               {
               }
               addr161:
               return;
               §§push(this._whiteSprite.parent == this.animationLayer);
            }
            §§goto(addr150);
         }
         this._whiteSprite.graphics.endFill();
         if(!_loc2_)
         {
            §§goto(addr120);
         }
         §§goto(addr150);
      }
      
      private function onCompleteWhiteBlend() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._blendInComplete = true;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr40);
         }
         this.blendOutWhiteLayer();
         addr40:
      }
      
      private function blendOutWhiteLayer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._blendOut);
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop());
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr63);
               }
               addr62:
               addr63:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     addr66:
                     TweenMax.to(this._whiteSprite,0.2,{"alpha":0});
                  }
               }
               return;
               §§push(§§pop());
            }
            §§pop();
            if(_loc2_)
            {
            }
            §§goto(addr66);
         }
         §§push(this._blendInComplete);
         if(!_loc2_)
         {
            §§goto(addr62);
         }
         §§goto(addr63);
      }
      
      private function animatedPanTo(param1:Point) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE);
            if(_loc3_)
            {
            }
            var _loc2_:Pt = IsoMath.isoToScreen(new Pt(param1.x * this._playfieldProxy.tileSize,param1.y * this._playfieldProxy.tileSize));
            if(_loc4_)
            {
               TweenMax.to(this._animatedPan,1,{
                  "x":_loc2_.x,
                  "y":_loc2_.y,
                  "onUpdate":this.animatedPanStepper,
                  "onComplete":this.animatedPanComplete,
                  "ease":Expo.easeOut
               });
            }
            return;
            addr32:
         }
         this._animatedPan = this._view.currentPt;
         §§goto(addr32);
      }
      
      private function animatedPanStepper() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Pt = new Pt(this._animatedPan.x,this._animatedPan.y);
         if(!_loc2_)
         {
            this._mouseDragFieldMoveControl.showPosition(_loc1_);
         }
      }
      
      private function animatedPanComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.FIELD_RESET);
         }
      }
      
      private function onMouseMove(param1:Event = null) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Point = new Point(this._view.mouseX,this._view.mouseY);
         if(_loc3_ || _loc3_)
         {
            this._capturePoint = this._view.localToIso(_loc2_);
            if(_loc4_ && Boolean(this))
            {
            }
            §§goto(addr62);
         }
         this._playfieldProxy.mouse2dPoint = this._capturePoint;
         addr62:
      }
      
      private function set enableMainView(param1:Boolean) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:MainView = viewComponent as MainView;
         if(_loc4_)
         {
            _loc2_.mouseEnabled = _loc2_.mouseChildren = param1;
         }
      }
      
      private function get fieldLayer() : SpriteVisualElement
      {
         var _loc1_:MainView = viewComponent as MainView;
         return _loc1_.fieldlayer as SpriteVisualElement;
      }
      
      private function get parallelLayer() : Group
      {
         var _loc1_:MainView = viewComponent as MainView;
         return _loc1_.infoandIconLayer as Group;
      }
      
      private function get backGroundLayer() : Sprite
      {
         var _loc1_:MainView = viewComponent as MainView;
         return _loc1_.backgroundLayer as Sprite;
      }
      
      private function get animationLayer() : Sprite
      {
         var _loc1_:MainView = viewComponent as MainView;
         return _loc1_.animationlayer as Sprite;
      }
      
      public function get forgroundContainer() : Sprite
      {
         return this._view.foregroundContainer;
      }
      
      private function renewExpansionSaleMarker() : void
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:FeatureProxy = null;
         var _loc3_:ExpansionFieldObjectVo = null;
         var _loc4_:Sprite = null;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:Point = null;
         if(_loc11_)
         {
            this._view.foregroundContainer.mouseChildren = this._view.foregroundContainer.mouseEnabled = false;
         }
         var _loc1_:FieldInfoLayerProxy = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
         do
         {
            if(!this._expansionSaleMarker.length)
            {
               if(_loc11_)
               {
                  if(this._expansionSaleProxy.expansionSaleActive)
                  {
                     break;
                  }
                  §§goto(addr268);
               }
               break;
            }
            this._view.foregroundContainer.removeChild(this._expansionSaleMarker.pop());
         }
         while(!(_loc12_ && Boolean(_loc1_)));
         
         _loc2_ = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         if(!_loc12_)
         {
            if(_loc2_.isFeatureEnabled(ServerFeatureConstants.EXPANSION))
            {
               if(_loc11_)
               {
               }
            }
            §§goto(addr268);
         }
         var _loc8_:int = 0;
         if(!_loc12_)
         {
            for each(_loc3_ in this._playfieldExpansionsProxy.validExpansionsInactive)
            {
               if(!_loc12_)
               {
                  §§push(this._playfieldExpansionsProxy.isBuyableExpansions(_loc3_.configPlayfieldItemVo.id));
                  if(!_loc12_)
                  {
                     if(!§§pop())
                     {
                        continue;
                     }
                     if(_loc11_)
                     {
                        §§push(this._expansionSaleProxy.getIsExpansionOnSale(_loc3_.configOrigin));
                     }
                  }
                  if(!§§pop())
                  {
                     continue;
                  }
               }
               _loc4_ = new SaleMarker();
               if(!(_loc12_ && Boolean(_loc2_)))
               {
                  this._expansionSaleMarker.push(_loc4_);
                  if(_loc11_)
                  {
                     _loc4_.mouseEnabled = _loc4_.mouseChildren = false;
                     if(_loc12_)
                     {
                     }
                     addr212:
                     addr210:
                     §§push((_loc3_.dimensions.y + 3) * this._playfieldProxy.tileSize);
                     if(!_loc12_)
                     {
                        addr222:
                        addr221:
                        §§push(§§pop() - 30);
                        if(_loc11_)
                        {
                        }
                        addr226:
                        _loc6_ = §§pop();
                     }
                     §§goto(addr226);
                     §§push(§§pop());
                  }
                  _loc4_.cacheAsBitmap = true;
                  if(!_loc12_)
                  {
                     §§push(_loc3_.dimensions);
                     if(_loc11_)
                     {
                        §§push((§§pop().x + 3) * this._playfieldProxy.tileSize);
                        if(_loc11_)
                        {
                           §§push(35);
                           if(_loc11_ || Boolean(_loc1_))
                           {
                              §§push(§§pop() - §§pop());
                              if(_loc11_ || Boolean(_loc2_))
                              {
                                 §§push(§§pop());
                                 if(!(_loc12_ && Boolean(this)))
                                 {
                                    _loc5_ = §§pop();
                                    if(_loc12_)
                                    {
                                    }
                                 }
                                 §§goto(addr226);
                              }
                           }
                           §§goto(addr222);
                        }
                        §§goto(addr221);
                     }
                     §§goto(addr212);
                  }
                  §§goto(addr210);
               }
               _loc7_ = _loc1_.isoToStage(_loc5_,_loc6_);
               if(!(_loc12_ && Boolean(_loc3_)))
               {
                  _loc4_.x = _loc7_.x;
                  if(_loc11_)
                  {
                     _loc4_.y = _loc7_.y;
                     if(!_loc11_)
                     {
                        continue;
                     }
                  }
                  this._view.foregroundContainer.addChild(_loc4_);
               }
            }
         }
         addr268:
      }
      
      private function addResourceInfo(param1:ConfigGroundRestrictionDTO) : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc2_:Sprite = null;
         var _loc3_:* = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:ConfigGroundRestrictionShapePointDTO = null;
         var _loc6_:ConfigGroundRestrictionShapeDTO = null;
         var _loc7_:Array = null;
         var _loc8_:ConfigGroundRestrictionShapePointDTO = null;
         var _loc9_:FieldInfoLayerProxy = null;
         var _loc10_:Point = null;
         if(_loc16_)
         {
            if(param1.whiteList)
            {
            }
            §§goto(addr325);
         }
         for each(_loc6_ in param1.configGroundRestrictionShapes)
         {
            if(_loc16_)
            {
               §§push(param1.groundType);
               if(!(_loc15_ && Boolean(this)))
               {
                  §§push(ServerRestrictionConstants.CLAYPIT);
                  if(_loc16_ || Boolean(_loc2_))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!_loc15_)
                        {
                           _loc2_ = new ClaypitMarker();
                           if(_loc16_ || Boolean(this))
                           {
                           }
                           addr168:
                           _loc7_ = new Array();
                           if(!(_loc15_ && Boolean(_loc3_)))
                           {
                              var _loc13_:int = 0;
                              if(!(_loc15_ && Boolean(_loc3_)))
                              {
                                 for each(_loc8_ in _loc6_.shapePoints)
                                 {
                                    if(_loc16_)
                                    {
                                       _loc7_.push(_loc8_);
                                    }
                                 }
                              }
                           }
                           _loc7_ = _loc7_.sortOn("shapePosition",Array.NUMERIC);
                           _loc5_ = _loc7_[0];
                           §§push(_loc5_.x * this._playfieldProxy.tileSize);
                           if(!(_loc15_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(_loc16_)
                              {
                              }
                              addr253:
                              _loc4_ = §§pop();
                              addr252:
                              if(!_loc15_)
                              {
                                 this._view.foregroundContainer.addChild(_loc2_);
                              }
                              addr261:
                              _loc9_ = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
                              _loc10_ = _loc9_.isoToStage(_loc3_,_loc4_);
                              if(_loc16_ || Boolean(_loc2_))
                              {
                                 _loc2_.x = _loc10_.x - _loc2_.width / 2;
                                 if(!_loc16_)
                                 {
                                    continue;
                                 }
                              }
                              _loc2_.y = _loc10_.y - (this._playfieldProxy.tileSize + 5);
                              if(!(_loc15_ && Boolean(_loc3_)))
                              {
                                 this._resourceMarker.push(_loc2_);
                              }
                              continue;
                           }
                           _loc3_ = §§pop();
                           if(_loc16_ || Boolean(this))
                           {
                              §§push(_loc5_.y * this._playfieldProxy.tileSize);
                              if(_loc16_)
                              {
                                 §§goto(addr252);
                              }
                              §§goto(addr253);
                           }
                           §§goto(addr261);
                        }
                     }
                     else
                     {
                        §§push(param1.groundType);
                        if(!(_loc15_ && Boolean(param1)))
                        {
                           §§push(ServerRestrictionConstants.SPRING);
                           if(!_loc15_)
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!(_loc15_ && Boolean(this)))
                                 {
                                    _loc2_ = new SpringMarker();
                                 }
                              }
                              else
                              {
                                 §§push(param1.groundType);
                              }
                           }
                        }
                     }
                     addr127:
                     if(_loc2_ == null)
                     {
                        continue;
                     }
                     if(_loc16_)
                     {
                        _loc2_.mouseEnabled = _loc2_.mouseChildren = false;
                        if(!(_loc15_ && Boolean(this)))
                        {
                           this._view.foregroundContainer.mouseChildren = this._view.foregroundContainer.mouseEnabled = false;
                        }
                     }
                     §§goto(addr168);
                  }
                  addr122:
                  if(§§pop() == §§pop())
                  {
                  }
                  §§goto(addr127);
               }
               §§goto(addr122);
               §§push(ServerRestrictionConstants.FISHINGGROUND);
            }
            _loc2_ = new FishingGroundMarker();
            §§goto(addr127);
         }
         addr325:
      }
      
      private function get horizonProxy() : HorizonProxy
      {
         return facade.retrieveProxy(HorizonProxy.NAME) as HorizonProxy;
      }
      
      private function get maxWidthMotionLimit() : Number
      {
         return HorizionSettingsVo.maxWidthMotionLimit(this._playfieldProxy.config.gfxId);
      }
      
      private function get maxHeightMotionLimit() : Number
      {
         return HorizionSettingsVo.maxHeightMotionLimit(this._playfieldProxy.config.gfxId);
      }
   }
}

