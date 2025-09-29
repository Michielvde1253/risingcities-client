package net.bigpoint.cityrama.view.field
{
   import as3isolib.display.IsoGroup;
   import as3isolib.display.primitive.IsoRectangle;
   import as3isolib.enum.IsoOrientation;
   import as3isolib.graphics.BitmapFill;
   import as3isolib.graphics.Stroke;
   import com.greensock.TweenMax;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.controller.infrastructure.heatmap.ListenMouseMoveForChangeHeatmapCommand;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.model.common.SecurityMatrix;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.infrastructure.vo.SecurityStatusVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.urbies.SpawnProxy;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SecurityGradeHeatMapMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "SecurityGradeHeatMapMediator";
      
      public static const RED:uint = 4294935552;
      
      public static const GREEN:uint = 4278255414;
      
      public static const YELLOW:uint = 4294377216;
      
      private static const WHITE:uint = 4289374890;
      
      private static const RANGE_RECT_COLOR:uint = 6152958;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "SecurityGradeHeatMapMediator";
         if(_loc1_ || _loc2_)
         {
            RED = 4294935552;
            if(_loc1_)
            {
            }
            addr64:
            WHITE = 4289374890;
            if(!_loc2_)
            {
               addr69:
               RANGE_RECT_COLOR = 6152958;
            }
         }
         GREEN = 4278255414;
         if(_loc1_)
         {
            YELLOW = 4294377216;
            if(_loc1_ || SecurityGradeHeatMapMediator)
            {
            }
            §§goto(addr69);
         }
         §§goto(addr64);
      }
      
      private const BLOCKED_BY_DEVICE:uint = 291923558;
      
      private const HEATRECTCONTAINERALPHA:Number = 0.5;
      
      private var _matrixProxy:SecurityMatrixProxy;
      
      private var _spawnProxy:SpawnProxy;
      
      private var _appmodeProxy:ApplicationModeProxy;
      
      private var _basementViewProxy:BasementViewProxy;
      
      private var _fireHeatMap:BitmapData;
      
      private var _policeHeatMap:BitmapData;
      
      private var _hospitalHeatMap:BitmapData;
      
      private var _heatMapDict:Dictionary;
      
      private var tilesize:Number;
      
      private var _heatRect:IsoRectangle;
      
      private var _playfieldExpansionsProxy:PlayfieldExpansionsProxy;
      
      private var maxSize:Rectangle;
      
      private var _currentViewedType:String = "";
      
      private var _heatFill:BitmapFill;
      
      private var _oldBitmapData:BitmapData;
      
      private var _oldMousePoint:Point;
      
      private var _tempBMPdata:BitmapData;
      
      private var showDelay:TweenMax;
      
      private var _rangeRects:Vector.<IsoRectangle>;
      
      public function SecurityGradeHeatMapMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            super(param1,param2);
         }
      }
      
      private function prepare() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IsoRectangle = null;
         if(_loc6_)
         {
            this._heatMapDict = new Dictionary();
            if(_loc6_)
            {
               this._heatMapDict[ServerTagConstants.POLICE_DEPARTMENT] = this._policeHeatMap;
               if(!_loc5_)
               {
                  this._heatMapDict[ServerTagConstants.FIRE_DEPARTMENT] = this._fireHeatMap;
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     this._heatMapDict[ServerTagConstants.HOSPITAL] = this._hospitalHeatMap;
                     if(!(_loc5_ && _loc1_))
                     {
                        this._matrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
                        if(!(_loc5_ && _loc3_))
                        {
                           this._spawnProxy = facade.retrieveProxy(SpawnProxy.NAME) as SpawnProxy;
                           if(_loc5_)
                           {
                           }
                        }
                     }
                     this._playfieldExpansionsProxy = facade.retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
                     addr107:
                  }
                  addr97:
                  this._appmodeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
                  if(!_loc5_)
                  {
                     §§goto(addr107);
                  }
               }
               this._basementViewProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
               if(!_loc5_)
               {
                  §§goto(addr97);
               }
            }
         }
         var _loc1_:PlayfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            this.maxSize = _loc1_.maxUsablePlayfieldSize;
            if(_loc6_)
            {
               this.tilesize = _loc1_.tileSize;
               if(_loc5_ && Boolean(this))
               {
               }
            }
            §§goto(addr177);
         }
         this._rangeRects = new <IsoRectangle>[new IsoRectangle(),new IsoRectangle(),new IsoRectangle()];
         addr177:
         for each(_loc2_ in this._rangeRects)
         {
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               _loc2_.setSize(1,1,0);
               if(_loc6_ || Boolean(this))
               {
                  _loc2_.strokes = [new Stroke(2,RANGE_RECT_COLOR)];
               }
            }
         }
         if(_loc6_ || Boolean(_loc1_))
         {
            this.prepareRangeRects();
         }
      }
      
      private function getHeatmap(param1:SecurityMatrix, param2:String) : BitmapData
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:* = NaN;
         var _loc5_:SecurityStatusVo = null;
         var _loc7_:* = 0;
         var _loc4_:BitmapData = new BitmapData(this.maxSize.width + this.maxSize.x,this.maxSize.height + this.maxSize.y,true,16777215);
         _loc4_.lock();
         var _loc6_:int = this.maxSize.x;
         while(true)
         {
            §§push(_loc6_);
            loop1:
            while(true)
            {
               if(§§pop() >= this.maxSize.width)
               {
                  if(_loc10_)
                  {
                     addr397:
                     _loc4_.unlock();
                  }
               }
               else
               {
                  §§push(int(this.maxSize.y));
                  if(!_loc9_)
                  {
                     _loc7_ = §§pop();
                     if(_loc10_ || Boolean(param2))
                     {
                        do
                        {
                           §§push(_loc7_);
                        }
                        while(_loc10_ || Boolean(param2));
                        
                        continue;
                        addr357:
                     }
                     while(true)
                     {
                        _loc5_ = param1.getTileInformation(_loc6_,_loc7_,param2);
                        §§push(_loc5_ == null);
                        if(!_loc9_)
                        {
                           §§push(!§§pop());
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(_loc10_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc9_ && Boolean(param1))
                                    {
                                    }
                                 }
                                 addr128:
                                 §§push(§§pop());
                              }
                              if(§§pop())
                              {
                                 if(_loc10_ || Boolean(this))
                                 {
                                    §§pop();
                                    if(_loc10_)
                                    {
                                       addr333:
                                       §§push(_loc5_.level);
                                       if(_loc10_)
                                       {
                                          addr144:
                                          §§push(§§pop());
                                       }
                                       switch(§§pop())
                                       {
                                          case 0:
                                             §§push(RED);
                                             if(_loc9_ && Boolean(param1))
                                             {
                                                addr208:
                                                _loc3_ = §§pop();
                                                addr207:
                                                if(_loc9_ && Boolean(this))
                                                {
                                                }
                                                break;
                                             }
                                             §§push(§§pop());
                                             if(!(_loc9_ && Boolean(param2)))
                                             {
                                                _loc3_ = §§pop();
                                                if(_loc9_)
                                                {
                                                   addr203:
                                                }
                                             }
                                             else
                                             {
                                                addr177:
                                                _loc3_ = §§pop();
                                                if(_loc10_ || Boolean(param1))
                                                {
                                                }
                                             }
                                             addr336:
                                             _loc4_.setPixel32(_loc6_ - this.maxSize.x,_loc7_ - this.maxSize.y,_loc3_);
                                             break;
                                          case 1:
                                             §§push(YELLOW);
                                             if(_loc10_)
                                             {
                                                §§push(§§pop());
                                                if(!_loc10_)
                                                {
                                                   addr200:
                                                   _loc3_ = §§pop();
                                                   if(_loc10_)
                                                   {
                                                      §§goto(addr203);
                                                   }
                                                   break;
                                                }
                                                §§goto(addr177);
                                             }
                                             else
                                             {
                                                §§goto(addr207);
                                             }
                                          case 2:
                                             §§push(GREEN);
                                             if(_loc10_)
                                             {
                                                §§push(§§pop());
                                                if(!_loc9_)
                                                {
                                                   §§goto(addr200);
                                                }
                                                §§goto(addr336);
                                             }
                                             else
                                             {
                                                §§goto(addr207);
                                             }
                                          case 3:
                                             §§goto(addr208);
                                             §§push(this.BLOCKED_BY_DEVICE);
                                          default:
                                             §§goto(addr336);
                                       }
                                       continue loop4;
                                    }
                                    addr169:
                                    §§goto(addr336);
                                 }
                              }
                              addr145:
                              if(§§pop())
                              {
                                 if(!_loc9_)
                                 {
                                    §§push(_loc5_.level);
                                    if(_loc10_ || Boolean(param1))
                                    {
                                       var _loc8_:* = §§pop();
                                       if(!_loc9_)
                                       {
                                          §§push(SecurityStatusVo.LEVEL_1);
                                          if(_loc10_ || Boolean(_loc3_))
                                          {
                                             §§push(_loc8_);
                                             if(!_loc9_)
                                             {
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                      §§push(0);
                                                      if(_loc10_ || Boolean(param2))
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr270:
                                                      §§push(1);
                                                      if(_loc10_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                   }
                                                   addr332:
                                                }
                                                else
                                                {
                                                   §§push(SecurityStatusVo.LEVEL_2);
                                                   if(_loc9_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr332);
                                             }
                                             addr267:
                                             if(§§pop() === §§pop())
                                             {
                                                if(_loc10_)
                                                {
                                                   §§goto(addr270);
                                                }
                                                else
                                                {
                                                   addr319:
                                                   §§push(3);
                                                   if(_loc10_ || Boolean(_loc3_))
                                                   {
                                                      addr327:
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(SecurityStatusVo.LEVEL_3);
                                                if(!(_loc9_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc8_);
                                                   if(!(_loc9_ && Boolean(_loc3_)))
                                                   {
                                                      addr296:
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(!_loc10_)
                                                         {
                                                            §§goto(addr319);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(SecurityStatusVo.BLOCKED_BY_DEVICE);
                                                         if(_loc10_ || Boolean(param1))
                                                         {
                                                            §§push(_loc8_);
                                                         }
                                                      }
                                                      §§goto(addr327);
                                                   }
                                                   if(§§pop() === §§pop())
                                                   {
                                                      §§goto(addr319);
                                                   }
                                                   else
                                                   {
                                                      §§push(4);
                                                   }
                                                }
                                             }
                                             §§goto(addr332);
                                          }
                                          §§push(_loc8_);
                                          if(_loc10_)
                                          {
                                             §§goto(addr267);
                                          }
                                          §§goto(addr296);
                                       }
                                       §§push(2);
                                       if(_loc9_ && Boolean(param1))
                                       {
                                       }
                                       §§goto(addr332);
                                    }
                                    §§goto(addr333);
                                 }
                                 while(true)
                                 {
                                    _loc7_++;
                                    if(_loc10_ || Boolean(param1))
                                    {
                                       §§goto(addr357);
                                    }
                                    break;
                                 }
                                 addr349:
                              }
                              §§goto(addr336);
                           }
                           addr125:
                           §§push(!§§pop());
                           if(!_loc9_)
                           {
                              §§goto(addr128);
                           }
                           §§goto(addr145);
                        }
                        §§pop();
                        if(!_loc9_)
                        {
                           §§push(_loc5_.level);
                           if(_loc10_)
                           {
                              §§push(§§pop() == 0);
                              if(!_loc9_)
                              {
                                 §§goto(addr125);
                              }
                              §§goto(addr128);
                           }
                           §§goto(addr144);
                        }
                        §§goto(addr169);
                     }
                     addr83:
                  }
                  while(true)
                  {
                     if(§§pop() >= this.maxSize.height + this.maxSize.y)
                     {
                        if(!(_loc10_ || Boolean(this)))
                        {
                           break loop1;
                        }
                        _loc6_++;
                        if(_loc10_)
                        {
                           break loop1;
                        }
                        §§goto(addr397);
                     }
                     else
                     {
                        if(!this.isOutsideActivePlayfield(_loc6_,_loc7_))
                        {
                           if(!(_loc10_ || Boolean(_loc3_)))
                           {
                              break loop1;
                           }
                           _loc3_ = WHITE;
                           if(!_loc9_)
                           {
                              §§goto(addr83);
                           }
                           else
                           {
                              §§goto(addr397);
                           }
                        }
                        §§goto(addr349);
                     }
                  }
               }
               return _loc4_;
            }
         }
      }
      
      private function isOutsideActivePlayfield(param1:int, param2:int) : Boolean
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:ExpansionFieldObjectVo = null;
         var _loc4_:Rectangle = null;
         for each(_loc3_ in this._playfieldExpansionsProxy.validExpansionsInactive)
         {
            _loc4_ = _loc3_.matrixCoordinates;
            if(_loc4_.containsPoint(new Point(param1,param2)))
            {
               if(!_loc8_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function showHeatMap(param1:String) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!(_loc6_ && _loc2_))
         {
            this.component.removeAllChildren();
            if(_loc5_)
            {
               this.prepareRangeRects();
               if(_loc5_)
               {
                  this._currentViewedType = param1;
                  if(_loc6_ && _loc2_)
                  {
                  }
               }
            }
            addr43:
            var _loc2_:PlayfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
            if(_loc5_ || Boolean(this))
            {
               this.maxSize = _loc2_.maxUsablePlayfieldSize;
               if(_loc5_)
               {
                  §§push(this._heatRect);
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     addr110:
                     §§push(this.maxSize.width * this.tilesize);
                     if(!_loc6_)
                     {
                        §§push(this.maxSize.height * this.tilesize);
                        if(_loc5_ || Boolean(param1))
                        {
                           §§push(0);
                           if(!_loc6_)
                           {
                              §§pop().setSize(§§pop(),§§pop(),§§pop());
                              if(!_loc6_)
                              {
                                 §§push(this._heatRect);
                                 if(_loc5_)
                                 {
                                 }
                                 addr127:
                                 §§pop().strokes = [];
                              }
                           }
                           addr117:
                           §§pop().moveTo(§§pop(),§§pop(),§§pop());
                           if(_loc5_ || Boolean(this))
                           {
                           }
                        }
                        addr116:
                        §§goto(addr117);
                        §§push(0);
                     }
                     §§goto(addr116);
                     §§push(this.maxSize.y * this.tilesize);
                  }
                  §§goto(addr110);
                  §§push(this.maxSize.x * this.tilesize);
               }
               §§goto(addr127);
               §§push(this._heatRect);
            }
            var _loc3_:BitmapData = this.getHeatmap(this._matrixProxy.securityMatrix,param1);
            if(_loc5_ || Boolean(param1))
            {
               this._heatMapDict[param1] = _loc3_;
               if(_loc5_ || Boolean(_loc2_))
               {
                  this._oldBitmapData = _loc3_.clone();
                  if(_loc6_ && Boolean(_loc3_))
                  {
                  }
               }
               this._matrixProxy.validate(param1);
            }
            var _loc4_:Matrix = new Matrix();
            _loc4_.scale(this.tilesize,this.tilesize);
            if(_loc5_ || Boolean(_loc2_))
            {
               this._heatFill = new BitmapFill(this._heatMapDict[param1],IsoOrientation.XY,_loc4_);
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  §§push(this._heatRect);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§pop().fills = [this._heatFill];
                     §§goto(addr271);
                  }
                  §§pop().container.alpha = 0;
                  if(_loc5_)
                  {
                     TweenMax.to(this._heatRect.container,1.5,{"alpha":this.HEATRECTCONTAINERALPHA});
                     if(_loc5_)
                     {
                     }
                     §§goto(addr271);
                  }
                  addr254:
                  sendNotification(ApplicationNotificationConstants.HIDE_ALL_ICONS);
                  if(!_loc6_)
                  {
                     this._spawnProxy.enabled = false;
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        addr271:
                        if(!_loc6_)
                        {
                           §§push(this._heatRect);
                        }
                        §§push(this._basementViewProxy);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§goto(addr334);
                        }
                        §§pop().changeBaseViewForAll();
                        if(_loc6_ && Boolean(_loc3_))
                        {
                        }
                        §§goto(addr334);
                     }
                     §§goto(addr324);
                  }
                  §§push(this._basementViewProxy);
                  if(!_loc6_)
                  {
                     addr321:
                     §§pop().setByUserAxn = false;
                     if(_loc5_)
                     {
                        §§goto(addr324);
                     }
                     §§goto(addr334);
                  }
                  §§goto(addr271);
               }
               this.component.addChild(this._heatRect);
               if(_loc5_)
               {
                  §§goto(addr254);
               }
               §§goto(addr324);
            }
            §§push(this._basementViewProxy);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§push(true);
               if(_loc5_)
               {
                  §§pop().isBaseViewEnabled = §§pop();
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr254);
                  }
                  addr334:
                  if(!§§pop().isBaseViewEnabled)
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                     }
                     addr324:
                     §§push(this._basementViewProxy);
                  }
                  facade.registerCommand(ApplicationNotificationConstants.MOUSE_MOVE_FOR_CHANGE_HEATMAP,ListenMouseMoveForChangeHeatmapCommand);
                  return;
               }
            }
            §§goto(addr321);
         }
         this._heatRect = new IsoRectangle();
         §§goto(addr43);
      }
      
      private function prepareRangeRects() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IsoRectangle = null;
         for each(_loc1_ in this._rangeRects)
         {
            if(_loc4_ || Boolean(this))
            {
               this.component.addChild(_loc1_);
               if(!_loc5_)
               {
                  _loc1_.container.visible = false;
               }
            }
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.prepare();
            if(_loc2_ || _loc1_)
            {
               this.buildInitialHeatMaps();
            }
         }
      }
      
      private function buildInitialHeatMaps() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this._fireHeatMap = this.getHeatmap(this._matrixProxy.securityMatrix,ServerTagConstants.FIRE_DEPARTMENT);
            if(!_loc1_)
            {
               §§push(this._matrixProxy);
               if(!_loc1_)
               {
                  addr84:
                  §§push(ServerTagConstants.FIRE_DEPARTMENT);
                  if(_loc2_ || _loc1_)
                  {
                     §§pop().validate(§§pop());
                     if(_loc2_)
                     {
                        this._policeHeatMap = this.getHeatmap(this._matrixProxy.securityMatrix,ServerTagConstants.POLICE_DEPARTMENT);
                        if(_loc2_ || _loc1_)
                        {
                        }
                        §§goto(addr94);
                     }
                     addr110:
                     §§push(this._matrixProxy);
                  }
                  §§pop().validate(§§pop());
                  if(_loc2_)
                  {
                     §§goto(addr94);
                  }
                  §§goto(addr110);
               }
               §§goto(addr114);
            }
         }
         §§push(this._matrixProxy);
         if(_loc2_)
         {
            §§push(ServerTagConstants.POLICE_DEPARTMENT);
            if(!(_loc1_ && Boolean(this)))
            {
               §§goto(addr84);
            }
            §§goto(addr114);
         }
         addr114:
         §§pop().validate(ServerTagConstants.HOSPITAL);
         addr94:
         this._hospitalHeatMap = this.getHeatmap(this._matrixProxy.securityMatrix,ServerTagConstants.HOSPITAL);
         if(_loc2_ || _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.SECURITY_GRID_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.getName());
         if(_loc4_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:* = _loc2_;
         if(!_loc5_)
         {
            §§goto(addr68);
         }
         §§push(0);
         if(_loc4_ || _loc3_)
         {
         }
         addr68:
         if(ApplicationNotificationConstants.SECURITY_GRID_CHANGED !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.redraw();
               if(!_loc5_)
               {
                  break;
               }
         }
      }
      
      private function redraw() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IsoRectangle = null;
         if(_loc4_ || _loc2_)
         {
            if(this._currentViewedType != "")
            {
            }
            §§goto(addr75);
         }
         var _loc3_:* = this._rangeRects;
         for each(_loc1_ in _loc3_)
         {
            if(_loc4_ || _loc3_)
            {
               _loc1_.container.visible = false;
            }
         }
         if(_loc4_)
         {
            this.showHeatMap(this._currentViewedType);
         }
         addr75:
      }
      
      private function get component() : IsoGroup
      {
         return super.viewComponent as IsoGroup;
      }
      
      public function hide() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._currentViewedType = "";
            if(_loc1_)
            {
               this.component.removeAllChildren();
               if(!(_loc2_ && _loc2_))
               {
                  sendNotification(ApplicationNotificationConstants.SHOW_ALL_ICONS);
                  if(!(_loc2_ && _loc1_))
                  {
                     if(this._appmodeProxy.mode == ApplicationModeProxy.MODE_NORMAL)
                     {
                        if(_loc1_ || Boolean(this))
                        {
                        }
                     }
                     addr65:
                     facade.removeCommand(ApplicationNotificationConstants.MOUSE_MOVE_FOR_CHANGE_HEATMAP);
                     if(_loc1_)
                     {
                        this._oldBitmapData = null;
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(this.showDelay);
                           if(_loc1_ || _loc1_)
                           {
                              if(§§pop())
                              {
                                 §§goto(addr120);
                              }
                              §§goto(addr115);
                           }
                           §§pop().kill();
                           if(_loc1_ || _loc2_)
                           {
                              addr115:
                              this._tempBMPdata = null;
                              if(_loc1_)
                              {
                                 addr120:
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§push(this.showDelay);
                                 }
                                 §§push(this._basementViewProxy);
                                 if(_loc1_ || Boolean(this))
                                 {
                                    §§push(§§pop().isBaseViewEnabled);
                                    if(!_loc2_)
                                    {
                                       §§push(§§pop());
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc1_ || _loc1_)
                                             {
                                             }
                                          }
                                       }
                                       addr165:
                                       if(§§pop())
                                       {
                                          if(_loc2_)
                                          {
                                          }
                                       }
                                       §§goto(addr211);
                                    }
                                    §§pop();
                                    if(_loc1_)
                                    {
                                    }
                                    addr210:
                                    this._basementViewProxy.changeBaseViewForAll();
                                    §§goto(addr208);
                                 }
                                 §§pop().setByUserAxn = false;
                                 if(_loc1_ || _loc1_)
                                 {
                                    addr208:
                                 }
                                 §§goto(addr211);
                              }
                              addr211:
                              return;
                           }
                        }
                        addr195:
                        §§push(this._basementViewProxy);
                        if(!_loc2_)
                        {
                           §§goto(addr120);
                        }
                        §§goto(addr210);
                     }
                  }
               }
               §§push(this._basementViewProxy);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(false);
                  if(!_loc2_)
                  {
                     §§pop().isBaseViewEnabled = §§pop();
                     if(_loc1_ || Boolean(this))
                     {
                        §§goto(addr195);
                     }
                     §§goto(addr210);
                  }
               }
               §§goto(addr120);
            }
            §§push(this._basementViewProxy);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop().setByUserAxn);
               if(!_loc2_)
               {
                  §§push(!§§pop());
               }
               §§goto(addr165);
            }
            §§goto(addr210);
         }
         this._spawnProxy.enabled = true;
         if(_loc1_ || _loc1_)
         {
            §§goto(addr65);
         }
         §§goto(addr195);
      }
      
      public function updateSingleGradeProviderVisual(param1:Point, param2:Point, param3:Vector.<ConfigSecurityGradeDTO>, param4:Boolean) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!_loc6_)
         {
            §§push(this._oldMousePoint == null);
            if(!_loc6_)
            {
               §§push(!§§pop());
               if(_loc5_ || Boolean(param3))
               {
               }
               §§goto(addr140);
            }
            §§push(§§pop());
            if(!(_loc6_ && Boolean(param1)))
            {
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     §§pop();
                     if(_loc5_)
                     {
                     }
                     addr75:
                     §§push(this._oldMousePoint.y == param1.y);
                     if(_loc5_)
                     {
                        addr83:
                        if(§§pop())
                        {
                           if(!_loc6_)
                           {
                              return;
                           }
                           addr111:
                           §§push(OptionsGlobalVariables.getInstance().highQuality);
                           if(!_loc6_)
                           {
                              addr116:
                              §§push(§§pop());
                              if(_loc5_)
                              {
                              }
                           }
                        }
                        else
                        {
                           addr101:
                           this._oldMousePoint = param1;
                           if(!(_loc6_ && Boolean(param3)))
                           {
                              §§goto(addr111);
                           }
                        }
                        addr131:
                        §§push(param4);
                        if(!(_loc6_ && Boolean(this)))
                        {
                           addr139:
                           §§push(§§pop());
                        }
                        §§goto(addr140);
                     }
                     §§goto(addr120);
                  }
                  §§pop();
                  if(_loc5_)
                  {
                     §§goto(addr131);
                  }
                  §§goto(addr143);
               }
               §§goto(addr56);
            }
            if(§§pop())
            {
               if(_loc5_ || Boolean(param3))
               {
                  §§pop();
                  if(!(_loc6_ && Boolean(param2)))
                  {
                     §§goto(addr75);
                  }
                  §§goto(addr101);
               }
               §§goto(addr116);
            }
            §§goto(addr83);
         }
         §§push(this._oldMousePoint.x == param1.x);
         if(!_loc6_)
         {
            addr56:
            §§push(§§pop());
            if(_loc6_)
            {
            }
            addr120:
            if(§§pop())
            {
               if(_loc6_ && Boolean(this))
               {
               }
            }
            addr140:
            if(§§pop())
            {
               if(_loc5_)
               {
                  addr143:
                  §§push(this.showDelay);
                  if(!_loc6_)
                  {
                     addr160:
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§push(this.showDelay);
                        }
                     }
                     this.showDelay = TweenMax.delayedCall(0.5,this.updateBitmapData,[param1,param2,param3]);
                     if(_loc5_)
                     {
                     }
                  }
                  §§pop().kill();
                  if(_loc5_ || Boolean(this))
                  {
                  }
                  §§goto(addr160);
               }
               this.updateRangeRect(param1,param2,param3);
               if(!_loc6_)
               {
                  §§goto(addr160);
               }
            }
            else
            {
               this.updateRangeRect(param1,param2,param3);
            }
            return;
         }
         §§goto(addr139);
      }
      
      private function updateRangeRect(param1:Point, param2:Point, param3:Vector.<ConfigSecurityGradeDTO>) : void
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc4_:IsoRectangle = null;
         var _loc6_:String = null;
         var _loc7_:ConfigSecurityGradeDTO = null;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         for each(_loc4_ in this._rangeRects)
         {
            _loc4_.container.visible = false;
         }
         if(!(_loc14_ && Boolean(param3)))
         {
            if(!(this._rangeRects[0] as IsoRectangle).hasParent)
            {
               if(_loc14_)
               {
               }
            }
            §§goto(addr71);
         }
         this.prepareRangeRects();
         addr71:
         var _loc5_:int = 0;
         if(_loc15_ || Boolean(param2))
         {
            if(param3.length > 0)
            {
               if(_loc14_)
               {
               }
               addr94:
               var _loc12_:int = 0;
               if(_loc15_ || Boolean(param1))
               {
                  var _loc13_:* = param3;
                  loop1:
                  while(true)
                  {
                     for each(_loc7_ in _loc13_)
                     {
                        if(_loc7_.type != _loc6_)
                        {
                           continue loop1;
                        }
                        if(_loc15_)
                        {
                           §§push(_loc7_.rangeY);
                           if(!_loc14_)
                           {
                              §§push(2);
                              if(!_loc14_)
                              {
                                 §§push(§§pop() * §§pop());
                                 if(_loc15_)
                                 {
                                    §§push(int(§§pop() + param2.y));
                                    if(_loc15_ || Boolean(param3))
                                    {
                                       _loc8_ = §§pop();
                                       addr242:
                                       addr254:
                                       if(!(_loc14_ && Boolean(param1)))
                                       {
                                          §§push(_loc7_.rangeX);
                                          if(_loc15_ || Boolean(param3))
                                          {
                                             §§push(2);
                                          }
                                       }
                                       §§push(int(Math.round(param1.y - param2.y / 2) - _loc7_.rangeY));
                                       if(!_loc14_)
                                       {
                                          addr257:
                                          _loc11_ = §§pop();
                                          if(!(_loc14_ && Boolean(param3)))
                                          {
                                             addr265:
                                             this._rangeRects[_loc5_].moveTo(_loc10_ * this.tilesize,_loc11_ * this.tilesize,0);
                                             if(!(_loc14_ && Boolean(param3)))
                                             {
                                                addr293:
                                                _loc5_++;
                                                if(!(_loc14_ && Boolean(param2)))
                                                {
                                                   addr301:
                                                   §§push(_loc5_);
                                                }
                                             }
                                             break loop1;
                                          }
                                          continue loop1;
                                       }
                                       if(§§pop() > this._rangeRects.length - 1)
                                       {
                                          if(_loc15_)
                                          {
                                             break loop1;
                                          }
                                       }
                                       continue loop1;
                                    }
                                    addr239:
                                    _loc10_ = §§pop();
                                    if(_loc15_)
                                    {
                                       §§goto(addr242);
                                    }
                                    §§goto(addr301);
                                 }
                                 addr173:
                                 §§push(int(§§pop() + param2.x));
                                 if(_loc15_ || Boolean(param3))
                                 {
                                 }
                                 §§goto(addr257);
                              }
                              §§push(§§pop() * §§pop());
                              if(!(_loc14_ && Boolean(param2)))
                              {
                                 §§goto(addr173);
                              }
                              §§goto(addr254);
                           }
                           _loc9_ = §§pop();
                           if(_loc15_)
                           {
                              this._rangeRects[_loc5_].setSize(_loc9_ * this.tilesize,_loc8_ * this.tilesize,0);
                              if(_loc14_)
                              {
                              }
                              §§goto(addr293);
                           }
                           §§goto(addr265);
                        }
                        this._rangeRects[_loc5_].container.visible = true;
                        if(!(_loc14_ && Boolean(param2)))
                        {
                           §§push(Math.round(param1.x - param2.x / 2) - _loc7_.rangeX);
                           if(!(_loc14_ && Boolean(param3)))
                           {
                              §§push(§§pop());
                              if(_loc15_)
                              {
                                 §§goto(addr239);
                              }
                           }
                           §§goto(addr242);
                        }
                        §§goto(addr265);
                     }
                  }
                  return;
               }
            }
            §§goto(addr314);
         }
         _loc6_ = param3[0].type;
         if(_loc15_)
         {
            §§goto(addr94);
         }
         addr314:
      }
      
      private function updateBitmapData(param1:Point, param2:Point, param3:Vector.<ConfigSecurityGradeDTO>) : void
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc4_:ConfigSecurityGradeDTO = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:* = 0;
         var _loc9_:* = NaN;
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         if(_loc15_)
         {
            §§push(this._heatMapDict[this._currentViewedType] == null);
            if(!(_loc14_ && Boolean(param3)))
            {
               if(!§§pop())
               {
                  if(_loc15_)
                  {
                  }
               }
               addr63:
               if(§§pop())
               {
                  if(!_loc14_)
                  {
                     return;
                  }
               }
               else
               {
                  addr69:
                  this._tempBMPdata = this._oldBitmapData.clone();
                  if(_loc14_)
                  {
                  }
               }
               addr79:
               loop0:
               for each(_loc4_ in param3)
               {
                  if(_loc4_.type != this._currentViewedType)
                  {
                     continue;
                  }
                  if(!_loc14_)
                  {
                     §§push(_loc4_.rangeX);
                     if(!_loc14_)
                     {
                        §§push(2);
                        if(_loc15_ || Boolean(this))
                        {
                           §§push(§§pop() * §§pop());
                           if(!(_loc14_ && Boolean(param3)))
                           {
                              §§push(int(§§pop() + param2.x));
                              if(_loc15_ || Boolean(param2))
                              {
                                 _loc5_ = §§pop();
                                 if(!(_loc14_ && Boolean(param1)))
                                 {
                                    §§push(_loc4_.rangeY);
                                    if(!_loc14_)
                                    {
                                       §§push(2);
                                       if(_loc15_ || Boolean(param1))
                                       {
                                       }
                                       loop1:
                                       while(true)
                                       {
                                          §§push(_loc6_);
                                          if(_loc15_ || Boolean(param2))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc15_ || Boolean(param1))
                                             {
                                                addr467:
                                                if(§§pop() >= §§pop())
                                                {
                                                   addr470:
                                                   if(_loc14_)
                                                   {
                                                   }
                                                   while(true)
                                                   {
                                                      §§push(_loc10_);
                                                   }
                                                   addr470:
                                                }
                                                else
                                                {
                                                   addr399:
                                                   §§push(this._tempBMPdata.getPixel32(_loc10_ - this.maxSize.x,_loc11_ - this.maxSize.y));
                                                   if(_loc15_ || Boolean(param2))
                                                   {
                                                      addr315:
                                                      while(true)
                                                      {
                                                         _loc9_ = §§pop();
                                                         §§push(_loc9_);
                                                         if(_loc14_ && Boolean(this))
                                                         {
                                                         }
                                                         addr365:
                                                         while(true)
                                                         {
                                                            §§push(RED);
                                                            if(!(_loc14_ && Boolean(param1)))
                                                            {
                                                               addr424:
                                                               if(§§pop() == §§pop())
                                                               {
                                                                  if(_loc15_)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        this._tempBMPdata.setPixel32(_loc10_ - this.maxSize.x,_loc11_ - this.maxSize.y,YELLOW);
                                                                        if(_loc15_ || Boolean(this))
                                                                        {
                                                                        }
                                                                     }
                                                                     addr376:
                                                                  }
                                                                  §§goto(addr470);
                                                               }
                                                               else
                                                               {
                                                                  §§push(_loc9_);
                                                               }
                                                               while(true)
                                                               {
                                                                  _loc11_++;
                                                                  if(!(_loc14_ && Boolean(param1)))
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc11_);
                                                                        if(!(_loc14_ && Boolean(param3)))
                                                                        {
                                                                           §§push(_loc8_);
                                                                           if(!(_loc14_ && Boolean(this)))
                                                                           {
                                                                              break;
                                                                           }
                                                                           addr472:
                                                                           while(true)
                                                                           {
                                                                              §§push(_loc5_);
                                                                           }
                                                                        }
                                                                     }
                                                                     continue loop1;
                                                                     addr432:
                                                                  }
                                                               }
                                                               addr424:
                                                            }
                                                            addr400:
                                                            while(true)
                                                            {
                                                               if(§§pop() == §§pop())
                                                               {
                                                                  if(_loc14_ && Boolean(param3))
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr424);
                                                            }
                                                         }
                                                      }
                                                      addr315:
                                                   }
                                                   while(true)
                                                   {
                                                      §§goto(addr400);
                                                   }
                                                   addr399:
                                                }
                                                while(true)
                                                {
                                                   _loc10_++;
                                                   if(_loc14_)
                                                   {
                                                      break;
                                                   }
                                                   §§goto(addr470);
                                                }
                                                continue loop0;
                                                addr467:
                                             }
                                             while(true)
                                             {
                                                if(§§pop() >= §§pop())
                                                {
                                                   continue loop0;
                                                }
                                                addr289:
                                                §§push(_loc8_);
                                                if(!_loc14_)
                                                {
                                                   addr281:
                                                   while(true)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc14_ && Boolean(param1))
                                                      {
                                                      }
                                                   }
                                                   addr281:
                                                }
                                                while(true)
                                                {
                                                   _loc11_ = §§pop();
                                                   if(!_loc14_)
                                                   {
                                                      §§goto(addr432);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr467);
                                                   }
                                                }
                                             }
                                             addr474:
                                          }
                                          while(true)
                                          {
                                             §§goto(addr474);
                                          }
                                       }
                                    }
                                    addr198:
                                    _loc7_ = §§pop();
                                    if(!_loc14_)
                                    {
                                       §§push(Math.round(param1.y - param2.y / 2) - _loc4_.rangeY);
                                       if(_loc15_ || Boolean(param3))
                                       {
                                          §§push(§§pop());
                                          if(!(_loc14_ && Boolean(param1)))
                                          {
                                             _loc8_ = §§pop();
                                             if(_loc15_ || Boolean(param2))
                                             {
                                                §§push(0);
                                                if(!(_loc14_ && Boolean(param2)))
                                                {
                                                   §§push(§§pop());
                                                   if(_loc15_ || Boolean(param1))
                                                   {
                                                      _loc9_ = §§pop();
                                                      if(!_loc15_)
                                                      {
                                                         continue;
                                                      }
                                                      §§push(_loc7_);
                                                      if(_loc14_)
                                                      {
                                                      }
                                                      §§goto(addr289);
                                                   }
                                                   §§goto(addr399);
                                                }
                                                §§goto(addr281);
                                             }
                                             §§goto(addr424);
                                          }
                                       }
                                       §§goto(addr315);
                                    }
                                 }
                                 while(true)
                                 {
                                    §§goto(addr424);
                                 }
                                 addr397:
                              }
                              §§push(§§pop());
                              if(_loc15_ || Boolean(param3))
                              {
                                 _loc10_ = §§pop();
                                 if(!_loc14_)
                                 {
                                    §§goto(addr470);
                                 }
                                 §§goto(addr376);
                              }
                              §§goto(addr281);
                           }
                           while(true)
                           {
                              §§push(WHITE);
                              if(_loc15_ || Boolean(this))
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc14_ && Boolean(param2))
                                    {
                                       continue loop0;
                                    }
                                    this._tempBMPdata.setPixel32(_loc10_ - this.maxSize.x,_loc11_ - this.maxSize.y,RED);
                                    if(!_loc14_)
                                    {
                                       §§goto(addr424);
                                    }
                                    §§goto(addr397);
                                 }
                                 else
                                 {
                                    §§push(_loc9_);
                                    if(_loc15_ || Boolean(param2))
                                    {
                                       §§goto(addr365);
                                    }
                                 }
                                 §§goto(addr399);
                              }
                              §§goto(addr400);
                           }
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc15_ || Boolean(param1))
                        {
                           §§push(int(§§pop() + param2.y));
                           if(!(_loc14_ && Boolean(this)))
                           {
                              _loc6_ = §§pop();
                              if(_loc15_ || Boolean(this))
                              {
                                 §§push(Math.round(param1.x - param2.x / 2) - _loc4_.rangeX);
                                 if(!_loc14_)
                                 {
                                    §§push(§§pop());
                                    if(_loc15_ || Boolean(param1))
                                    {
                                       §§goto(addr198);
                                    }
                                 }
                                 §§goto(addr315);
                              }
                              §§goto(addr424);
                           }
                           §§goto(addr281);
                        }
                        §§goto(addr365);
                     }
                     while(true)
                     {
                        §§goto(addr472);
                     }
                  }
                  while(true)
                  {
                     this._tempBMPdata.setPixel32(_loc10_ - this.maxSize.x,_loc11_ - this.maxSize.y,GREEN);
                     if(_loc15_)
                     {
                        §§goto(addr424);
                     }
                     §§goto(addr467);
                  }
               }
               if(!(_loc14_ && Boolean(param2)))
               {
                  this._tempBMPdata.unlock();
                  if(_loc14_ && Boolean(param1))
                  {
                  }
                  addr538:
                  this._heatRect.fills = [this._heatFill];
                  addr536:
                  if(!_loc14_)
                  {
                     addr544:
                     TweenMax.to(this._heatRect.container,1.5,{"alpha":this.HEATRECTCONTAINERALPHA});
                  }
                  §§goto(addr554);
               }
               TweenMax.killTweensOf(this._heatRect.container);
               if(_loc15_)
               {
                  §§push(this._heatRect);
                  if(_loc15_)
                  {
                     §§pop().container.alpha = 0;
                     if(!(_loc14_ && Boolean(this)))
                     {
                        this._heatFill.source = this._tempBMPdata;
                        if(_loc14_ && Boolean(param3))
                        {
                        }
                        addr554:
                        return;
                     }
                     §§goto(addr544);
                  }
                  §§goto(addr538);
               }
               §§goto(addr536);
            }
            §§pop();
            if(!(_loc14_ && Boolean(this)))
            {
               §§goto(addr63);
               §§push(this._oldBitmapData == null);
            }
            §§goto(addr69);
         }
         this._tempBMPdata.lock();
         §§goto(addr79);
      }
      
      public function get tempBMPdata() : BitmapData
      {
         return this._tempBMPdata;
      }
      
      public function get currentViewedType() : String
      {
         return this._currentViewedType;
      }
      
      public function hideRangeRect() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IsoRectangle = null;
         if(_loc4_)
         {
            if(this._oldMousePoint)
            {
               if(_loc5_ && _loc2_)
               {
               }
            }
            §§goto(addr53);
         }
         this._oldMousePoint.x = this._oldMousePoint.y = -1;
         addr53:
         for each(_loc1_ in this._rangeRects)
         {
            if(!_loc5_)
            {
               _loc1_.container.visible = false;
            }
         }
      }
   }
}

