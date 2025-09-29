package net.bigpoint.cityrama.view.worldmap
{
   import as3isolib.geom.Pt;
   import com.greensock.TweenMax;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Sine;
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.UIComponent;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.ImageOutlineButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.event.SimpleEvent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Button;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class WorldMapLayer extends PaperPopupWindow
   {
      public static const EVENT_PLAYFIELD_SELECTED:String = "PLAYFIELD_SELECTED";
      
      private static var signPositions:Array;
      
      private static var signOffset:Pt;
      
      private static var shadowOffsetLocked:Pt;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         EVENT_PLAYFIELD_SELECTED = "PLAYFIELD_SELECTED";
         if(_loc2_ || WorldMapLayer)
         {
            signPositions = [new Pt(361,103),new Pt(220,306),new Pt(595,223),new Pt(663,59)];
            if(!_loc1_)
            {
               signOffset = new Pt(80,135);
               if(_loc2_)
               {
               }
            }
            addr95:
            _skinParts = {
               "moveArea":false,
               "closeButton":false,
               "controlBarGroup":false,
               "contentGroup":false,
               "backButton":false,
               "tabBar":false,
               "sideMenu":false,
               "titleDisplay":false
            };
         }
         §§goto(addr114);
      }
      
      private static var shadowOffset:Pt = new Pt(50,58);
      
      if(!(_loc1_ && WorldMapLayer))
      {
         shadowOffsetLocked = new Pt(43,80);
         if(_loc1_ && _loc2_)
         {
         }
         addr114:
         return;
      }
      §§goto(addr95);
      
      private var _1380801655bridge:BriskImageDynaLib;
      
      private var _1684811677cityBuildings1:BriskImageDynaLib;
      
      private var _1684811678cityBuildings2:BriskImageDynaLib;
      
      private var _1684811679cityBuildings3:BriskImageDynaLib;
      
      private var _1684811680cityBuildings4:BriskImageDynaLib;
      
      private var _295396334cityInactiveBackground2:BriskImageDynaLib;
      
      private var _295396335cityInactiveBackground3:BriskImageDynaLib;
      
      private var _295396336cityInactiveBackground4:BriskImageDynaLib;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _11016679playfieldButton1:ImageOutlineButton;
      
      private var _11016678playfieldButton2:ImageOutlineButton;
      
      private var _11016677playfieldButton3:ImageOutlineButton;
      
      private var _11016676playfieldButton4:ImageOutlineButton;
      
      private var _188097779scrollContentGroup:Group;
      
      private var _1019799188signShadow1:BriskImageDynaLib;
      
      private var _1019799189signShadow2:BriskImageDynaLib;
      
      private var _1019799190signShadow3:BriskImageDynaLib;
      
      private var _1019799191signShadow4:BriskImageDynaLib;
      
      private var _1791483012titleLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _showCloseButton:Boolean = false;
      
      private var _draggingMap:Boolean = false;
      
      private var _draggingMapStart:Pt;
      
      private var _validPlayfieldsDirty:Boolean;
      
      private var _validPlayfields:Array;
      
      public function WorldMapLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
                  this.width = 976;
                  if(!_loc2_)
                  {
                     this.maxWidth = 976;
                     if(!(_loc2_ && _loc2_))
                     {
                        this.height = 544;
                        if(_loc2_)
                        {
                        }
                     }
                     addr87:
                     this.mxmlContentFactory = new DeferredInstanceFromFunction(this._WorldMapLayer_Array1_c);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
               this.maxHeight = 544;
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr87);
               }
               §§goto(addr100);
            }
         }
         this.addEventListener("creationComplete",this.___WorldMapLayer_PaperPopupWindow1_creationComplete);
         addr100:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var factory:IFlexModuleFactory;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         factory = param1;
         if(!_loc4_)
         {
            super.moduleFactory = factory;
            if(!_loc4_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
               if(_loc4_)
               {
               }
               addr73:
               this.styleDeclaration.defaultFactory = function():void
               {
                  this.skinClass = WorldMapLayerSkin;
               };
            }
            if(!this.styleDeclaration)
            {
               if(_loc3_)
               {
                  this.styleDeclaration = new CSSStyleDeclaration(null,styleManager);
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(0.5);
         if(_loc6_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:int = 1;
         while(true)
         {
            if(_loc3_ > 4)
            {
               if(!(_loc5_ && _loc2_))
               {
                  this.titleLabel.text = LocaUtils.getString("rcl.booklayer.worldMap","rcl.booklayer.worldMap.title");
                  if(_loc6_)
                  {
                     break;
                  }
               }
            }
            else
            {
               §§push(this);
               §§push("signShadow");
               if(!_loc5_)
               {
                  §§push(§§pop() + _loc3_);
               }
               §§pop()[§§pop()].alpha = this["playfieldButton" + _loc3_].alpha = 0;
               if(_loc6_)
               {
                  §§push(this);
                  §§push("playfieldButton");
                  if(_loc6_)
                  {
                     §§push(§§pop() + _loc3_);
                  }
                  §§pop()[§§pop()].mouseEnabled = false;
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push(this);
                     §§push("signShadow");
                     if(!_loc5_)
                     {
                        §§push(§§pop() + _loc3_);
                     }
                     §§pop()[§§pop()].x = this["playfieldButton" + _loc3_].x = signPositions[_loc3_ - 1].x;
                     if(_loc5_)
                     {
                     }
                     break;
                  }
                  continue;
               }
               §§push(this);
               §§push("signShadow");
               if(!(_loc5_ && _loc2_))
               {
                  §§push(§§pop() + _loc3_);
               }
               §§pop()[§§pop()].y = this["playfieldButton" + _loc3_].y = signPositions[_loc3_ - 1].y;
               if(!(_loc6_ || _loc2_))
               {
                  break;
               }
               TweenMax.delayedCall(_loc2_,this.playButtonShowAnimation,[this["playfieldButton" + _loc3_],_loc3_ - 1]);
               if(!_loc6_)
               {
                  continue;
               }
               §§push(_loc2_);
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(§§pop() + 0.1);
                  if(_loc6_)
                  {
                  }
                  addr155:
                  _loc2_ = §§pop();
                  if(_loc5_)
                  {
                     continue;
                  }
                  _loc3_++;
                  if(_loc6_ || _loc2_)
                  {
                     continue;
                  }
               }
               §§goto(addr155);
               §§push(§§pop());
            }
            §§goto(addr199);
         }
         this.flavourLabel.text = LocaUtils.getString("rcl.booklayer.worldMap","rcl.booklayer.worldMap.flavour");
         addr199:
      }
      
      public function setData(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(param1 != this._showCloseButton)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._showCloseButton = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         invalidateProperties();
         addr46:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:int = 0;
         if(!(_loc3_ && _loc3_))
         {
            super.commitProperties();
            addr108:
            if(!_loc3_)
            {
               if(this.closeButton)
               {
                  if(_loc4_)
                  {
                     var _loc2_:*;
                     this.closeButton.includeInLayout = _loc2_ = this._showCloseButton;
                     this.closeButton.visible = _loc2_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr93);
                  }
               }
               §§push(this._validPlayfieldsDirty);
               if(_loc4_ || _loc2_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     addr82:
                     if(§§pop())
                     {
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           addr90:
                           §§pop();
                           if(_loc4_)
                           {
                              addr93:
                              §§goto(addr98);
                           }
                           §§goto(addr101);
                        }
                     }
                     addr98:
                     §§goto(addr95);
                  }
                  §§pop();
                  if(_loc4_)
                  {
                     §§push(this._validPlayfields);
                     if(_loc4_ || _loc3_)
                     {
                        §§push(§§pop());
                        if(_loc4_)
                        {
                        }
                        §§goto(addr90);
                     }
                     addr95:
                     if(this._validPlayfields.length >= 4)
                     {
                        if(!_loc3_)
                        {
                           addr101:
                           this._validPlayfieldsDirty = false;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     return;
                  }
               }
               §§goto(addr82);
               §§push(§§pop());
            }
            loop0:
            while(true)
            {
               §§push(_loc1_);
               loop1:
               while(true)
               {
                  §§push(4);
                  while(true)
                  {
                     if(§§pop() > §§pop())
                     {
                        if(_loc4_)
                        {
                           break;
                        }
                     }
                     else
                     {
                        §§push(this);
                        §§push("playfieldButton");
                        if(!_loc3_)
                        {
                           §§push(§§pop() + _loc1_);
                        }
                        §§pop()[§§pop()].enabled = this._validPlayfields[_loc1_ - 1];
                        if(_loc4_)
                        {
                           §§push(this);
                           §§push("cityBuildings");
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(§§pop() + _loc1_);
                           }
                           §§pop()[§§pop()].visible = this._validPlayfields[_loc1_ - 1];
                           if(!_loc3_)
                           {
                              §§push(_loc1_);
                              if(_loc3_ && Boolean(this))
                              {
                                 continue loop1;
                              }
                              §§push(1);
                              if(_loc3_ && Boolean(this))
                              {
                                 continue;
                              }
                              if(§§pop() > §§pop())
                              {
                                 if(!(_loc3_ && Boolean(_loc1_)))
                                 {
                                    §§push(this);
                                    §§push("cityInactiveBackground");
                                    if(_loc4_ || _loc3_)
                                    {
                                       §§push(§§pop() + _loc1_);
                                    }
                                    this["cityInactiveBackground" + _loc1_].includeInLayout = _loc2_ = !this._validPlayfields[_loc1_ - 1];
                                    §§pop()[§§pop()].visible = _loc2_;
                                    if(_loc3_ && _loc2_)
                                    {
                                    }
                                    addr289:
                                    _loc1_++;
                                    if(!_loc3_)
                                    {
                                       continue loop0;
                                    }
                                 }
                                 addr254:
                                 §§goto(addr289);
                              }
                              if(this._validPlayfields[_loc1_ - 1])
                              {
                                 if(_loc4_ || _loc2_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§push(this);
                                 §§push("playfieldButton");
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(§§pop() + _loc1_);
                                 }
                                 §§pop()[§§pop()].dynaBmpSourceName = "sign_locked";
                                 if(_loc4_)
                                 {
                                 }
                              }
                           }
                           addr271:
                           §§push(this);
                           §§push("signShadow");
                           if(!_loc3_)
                           {
                              §§push(§§pop() + _loc1_);
                           }
                           §§pop()[§§pop()].dynaBmpSourceName = "sign_shadow_lock";
                           if(_loc4_)
                           {
                              §§goto(addr289);
                           }
                        }
                        §§push(this);
                        §§push("playfieldButton");
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(§§pop() + _loc1_);
                        }
                        §§pop()[§§pop()].dynaBmpSourceName = "sign_playfield_" + _loc1_;
                        if(!_loc4_)
                        {
                           break;
                        }
                        §§push(this);
                        §§push("signShadow");
                        if(!_loc3_)
                        {
                           §§push(§§pop() + _loc1_);
                        }
                        §§pop()[§§pop()].dynaBmpSourceName = "sign_shadow";
                        if(!_loc3_)
                        {
                           §§goto(addr254);
                        }
                        else
                        {
                           §§goto(addr271);
                        }
                     }
                     §§goto(addr93);
                  }
                  this.bridge.visible = this.bridge.includeInLayout = this._validPlayfields[1];
                  §§goto(addr93);
               }
            }
         }
         _loc1_ = 1;
         §§goto(addr108);
      }
      
      private function onPlayfieldSelect(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            dispatchEvent(new SimpleEvent(EVENT_PLAYFIELD_SELECTED,this.playfieldButtonToIndex(param1.target as Button)));
         }
      }
      
      private function playfieldButtonToIndex(param1:Button) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:int = 1;
         loop0:
         while(true)
         {
            §§push(_loc2_);
            if(_loc4_)
            {
               while(§§pop() <= 4)
               {
                  if(param1 == this["playfieldButton" + _loc2_])
                  {
                     if(!_loc4_)
                     {
                        break;
                     }
                     §§push(_loc2_);
                     if(_loc4_)
                     {
                        return §§pop();
                     }
                     continue;
                  }
                  _loc2_++;
                  if(_loc3_)
                  {
                     break;
                  }
                  continue loop0;
               }
               §§push(0);
            }
            break;
         }
         return §§pop();
      }
      
      private function onPlayfieldOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1.target is Button)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr47);
         }
         this.playButtonOverAnimation(param1.target as Button,this.playfieldButtonToIndex(param1.target as Button) - 1);
         addr47:
      }
      
      private function playButtonShowAnimation(param1:Button, param2:int) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_ || _loc3_)
         {
            if(TweenMax.isTweening(param1))
            {
               if(_loc6_)
               {
               }
            }
            else
            {
               param1.mouseEnabled = true;
            }
            var _loc3_:Number = Number(signPositions[param2].y);
            if(!_loc7_)
            {
               TweenMax.fromTo(param1,1,{"y":_loc3_ - 100},{
                  "y":_loc3_,
                  "ease":Bounce.easeOut
               });
               if(_loc7_ && Boolean(param2))
               {
               }
               §§goto(addr80);
            }
            TweenMax.fromTo(param1,0.5,{"alpha":0},{
               "alpha":1,
               "ease":Sine.easeIn
            });
            addr80:
            §§push(this);
            §§push("signShadow");
            if(_loc6_ || Boolean(param2))
            {
               §§push(§§pop() + (param2 + 1));
            }
            var _loc4_:UIComponent = §§pop()[§§pop()];
            _loc4_.x = 400;
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               _loc4_.y = 200;
               if(_loc7_ && Boolean(param2))
               {
               }
               §§goto(addr126);
            }
            _loc4_.includeInLayout = true;
            addr126:
            var _loc5_:Pt = shadowOffset;
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               if(!this._validPlayfields[param2])
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     _loc5_ = shadowOffsetLocked;
                  }
                  addr207:
                  TweenMax.fromTo(_loc4_,0.5,{"alpha":0},{
                     "alpha":1,
                     "ease":Sine.easeIn
                  });
               }
               TweenMax.fromTo(_loc4_,1,{
                  "y":_loc3_ + signOffset.y - _loc5_.y - 70,
                  "x":param1.x + signOffset.x - _loc5_.x + 150
               },{
                  "y":_loc3_ + signOffset.y - _loc5_.y,
                  "x":param1.x + signOffset.x - _loc5_.x,
                  "ease":Bounce.easeOut
               });
               if(_loc6_)
               {
                  §§goto(addr207);
               }
            }
            return;
         }
      }
      
      private function playButtonOverAnimation(param1:Button, param2:int) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         if(!(_loc7_ && Boolean(param2)))
         {
            if(TweenMax.isTweening(param1))
            {
               if(!_loc7_)
               {
                  return;
               }
            }
         }
         var _loc3_:Number = Number(signPositions[param2].y);
         §§push(0.1);
         if(!(_loc7_ && Boolean(param2)))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         if(_loc8_ || Boolean(this))
         {
            TweenMax.fromTo(param1,_loc4_,{"y":_loc3_},{
               "y":_loc3_ - 30,
               "ease":Linear.easeInOut
            });
            if(!(_loc7_ && Boolean(param1)))
            {
               TweenMax.fromTo(param1,0.5,{"y":_loc3_ - 30},{
                  "y":_loc3_,
                  "delay":0.1,
                  "ease":Bounce.easeOut
               });
            }
         }
         §§push(this);
         §§push("signShadow");
         if(_loc8_ || Boolean(this))
         {
            §§push(§§pop() + (param2 + 1));
         }
         var _loc5_:UIComponent = §§pop()[§§pop()];
         var _loc6_:Pt = shadowOffset;
         if(_loc8_ || Boolean(_loc3_))
         {
            if(!this._validPlayfields[param2])
            {
               if(!_loc7_)
               {
                  _loc6_ = shadowOffsetLocked;
               }
               addr182:
               TweenMax.fromTo(_loc5_,_loc4_,{"alpha":1},{
                  "alpha":0,
                  "ease":Sine.easeOut
               });
               if(!_loc7_)
               {
                  TweenMax.fromTo(_loc5_,0.5,{
                     "y":_loc3_ + signOffset.y - _loc6_.y - 25,
                     "x":param1.x + signOffset.x - _loc6_.x + 55
                  },{
                     "y":_loc3_ + signOffset.y - _loc6_.y,
                     "x":param1.x + signOffset.x - _loc6_.x,
                     "delay":_loc4_,
                     "ease":Bounce.easeOut
                  });
                  if(_loc7_)
                  {
                  }
               }
               TweenMax.fromTo(_loc5_,0.25,{"alpha":0},{
                  "alpha":1,
                  "delay":_loc4_,
                  "ease":Sine.easeIn
               });
            }
            TweenMax.fromTo(_loc5_,_loc4_,{
               "y":_loc3_ + signOffset.y - _loc6_.y,
               "x":param1.x + signOffset.x - _loc6_.x
            },{
               "y":_loc3_ + signOffset.y - _loc6_.y - 25,
               "x":param1.x + signOffset.x - _loc6_.x + 55,
               "ease":Sine.easeOut
            });
            if(_loc8_)
            {
               §§goto(addr182);
            }
         }
      }
      
      public function setValidPlayfields(param1:Array) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._validPlayfields = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               this._validPlayfieldsDirty = true;
               if(_loc2_ && _loc2_)
               {
               }
            }
            invalidateProperties();
         }
      }
      
      private function _WorldMapLayer_Array1_c() : Array
      {
         return [this._WorldMapLayer_Group1_i()];
      }
      
      private function _WorldMapLayer_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.maxWidth = 976;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.mxmlContent = [this._WorldMapLayer_BriskImageDynaLib1_c(),this._WorldMapLayer_BriskImageDynaLib2_i(),this._WorldMapLayer_BriskImageDynaLib3_i(),this._WorldMapLayer_BriskImageDynaLib4_i(),this._WorldMapLayer_BriskImageDynaLib5_i(),this._WorldMapLayer_BriskImageDynaLib6_i(),this._WorldMapLayer_BriskImageDynaLib7_i(),this._WorldMapLayer_BriskImageDynaLib8_i(),this._WorldMapLayer_BriskImageDynaLib9_i(),this._WorldMapLayer_BriskImageDynaLib10_i(),this._WorldMapLayer_BriskImageDynaLib11_i(),this._WorldMapLayer_BriskImageDynaLib12_i(),this._WorldMapLayer_BriskImageDynaLib13_i(),this._WorldMapLayer_ImageOutlineButton1_i(),this._WorldMapLayer_ImageOutlineButton2_i(),this._WorldMapLayer_ImageOutlineButton3_i(),this._WorldMapLayer_ImageOutlineButton4_i(),this._WorldMapLayer_VGroup1_c()];
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.id = "scrollContentGroup";
                        if(_loc2_)
                        {
                        }
                        §§goto(addr130);
                     }
                     §§goto(addr124);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr124);
            }
            §§goto(addr119);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr119:
            this.scrollContentGroup = _loc1_;
            if(_loc2_)
            {
               addr124:
               BindingManager.executeBindings(this,"scrollContentGroup",this.scrollContentGroup);
               §§goto(addr130);
            }
            addr130:
            return _loc1_;
         }
         §§goto(addr124);
      }
      
      private function _WorldMapLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "map";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.x = 42;
            if(!_loc2_)
            {
               _loc1_.y = 312;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.dynaLibName = "gui_popups_worldMap";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr72);
         }
         _loc1_.dynaBmpSourceName = "playfield_inactive_2";
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(!_loc2_)
            {
               _loc1_.includeInLayout = false;
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr72);
               }
               addr72:
               _loc1_.id = "cityInactiveBackground2";
               if(!_loc2_)
               {
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr94);
            }
            §§goto(addr84);
         }
         addr94:
         this.cityInactiveBackground2 = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"cityInactiveBackground2",this.cityInactiveBackground2);
         }
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.x = 474;
            if(!_loc3_)
            {
               _loc1_.y = 287;
               if(!_loc3_)
               {
                  _loc1_.dynaLibName = "gui_popups_worldMap";
                  if(_loc3_ && _loc2_)
                  {
                  }
                  _loc1_.visible = false;
                  addr49:
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_)
                     {
                     }
                     addr108:
                     this.cityInactiveBackground3 = _loc1_;
                     if(!_loc3_)
                     {
                        addr113:
                        BindingManager.executeBindings(this,"cityInactiveBackground3",this.cityInactiveBackground3);
                     }
                  }
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                     §§goto(addr113);
                  }
                  §§goto(addr108);
               }
               addr71:
               _loc1_.id = "cityInactiveBackground3";
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr81);
               }
            }
            return _loc1_;
         }
         _loc1_.dynaBmpSourceName = "playfield_inactive_3";
         if(_loc2_ || _loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr71);
      }
      
      private function _WorldMapLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.x = 523;
            if(_loc3_)
            {
            }
            §§goto(addr98);
         }
         _loc1_.y = 75;
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
         _loc1_.dynaBmpSourceName = "playfield_inactive_4";
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.visible = false;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr98);
            }
            _loc1_.id = "cityInactiveBackground4";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr98);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr98);
            }
            §§goto(addr103);
         }
         addr98:
         this.cityInactiveBackground4 = _loc1_;
         if(!_loc3_)
         {
            addr103:
            BindingManager.executeBindings(this,"cityInactiveBackground4",this.cityInactiveBackground4);
         }
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.x = 305;
            if(!_loc2_)
            {
               _loc1_.y = 326;
               if(_loc2_)
               {
               }
               addr45:
               _loc1_.dynaBmpSourceName = "bridge";
               if(_loc3_)
               {
                  _loc1_.visible = false;
                  if(!_loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr120);
                  }
                  §§goto(addr104);
               }
               _loc1_.id = "bridge";
               if(_loc3_ || _loc3_)
               {
                  addr82:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr104);
               }
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  addr104:
                  this.bridge = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     addr114:
                     BindingManager.executeBindings(this,"bridge",this.bridge);
                  }
                  addr120:
                  return _loc1_;
               }
               §§goto(addr114);
            }
         }
         _loc1_.dynaLibName = "gui_popups_worldMap";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr45);
         }
         §§goto(addr82);
      }
      
      private function _WorldMapLayer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.x = 285;
            if(!_loc2_)
            {
               _loc1_.y = 155;
               if(_loc3_ || _loc3_)
               {
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               addr94:
               BindingManager.executeBindings(this,"cityBuildings1",this.cityBuildings1);
               §§goto(addr100);
            }
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "city_buildings_1";
               if(!_loc2_)
               {
                  _loc1_.id = "cityBuildings1";
                  if(_loc2_)
                  {
                  }
                  addr100:
                  return _loc1_;
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr79);
               }
               §§goto(addr94);
            }
         }
         this.cityBuildings1 = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr79);
      }
      
      private function _WorldMapLayer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.x = 103;
            if(!_loc2_)
            {
               _loc1_.y = 311;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.dynaLibName = "gui_popups_worldMap";
                  if(!_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "city_buildings_2";
                     if(!_loc2_)
                     {
                        _loc1_.id = "cityBuildings2";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                              §§goto(addr94);
                           }
                        }
                        §§goto(addr84);
                     }
                  }
               }
            }
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr84:
            this.cityBuildings2 = _loc1_;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr94);
         }
         addr94:
         BindingManager.executeBindings(this,"cityBuildings2",this.cityBuildings2);
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.x = 520;
            if(!_loc3_)
            {
               _loc1_.y = 325;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.dynaLibName = "gui_popups_worldMap";
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "city_buildings_3";
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.id = "cityBuildings3";
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr98:
               BindingManager.executeBindings(this,"cityBuildings3",this.cityBuildings3);
            }
            §§goto(addr104);
         }
         this.cityBuildings3 = _loc1_;
         if(_loc2_)
         {
            §§goto(addr98);
         }
         addr104:
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.x = 575;
            if(_loc2_)
            {
               _loc1_.y = 107;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.dynaLibName = "gui_popups_worldMap";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr104);
               }
            }
            _loc1_.dynaBmpSourceName = "city_buildings_4";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr104);
         }
         _loc1_.id = "cityBuildings4";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr104);
            }
            this.cityBuildings4 = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"cityBuildings4",this.cityBuildings4);
         addr104:
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.id = "signShadow1";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.signShadow1 = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"signShadow1",this.signShadow1);
         addr79:
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
               }
               addr89:
               BindingManager.executeBindings(this,"signShadow2",this.signShadow2);
            }
            _loc1_.id = "signShadow2";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr89);
               }
               this.signShadow2 = _loc1_;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr89);
               }
            }
         }
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.includeInLayout = false;
         if(!_loc2_)
         {
            _loc1_.id = "signShadow3";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               this.signShadow3 = _loc1_;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr79);
               }
            }
         }
         addr79:
         BindingManager.executeBindings(this,"signShadow3",this.signShadow3);
         return _loc1_;
      }
      
      private function _WorldMapLayer_BriskImageDynaLib13_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
                  _loc1_.id = "signShadow4";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr80);
               }
               §§goto(addr59);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr59:
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr80);
            }
         }
         this.signShadow4 = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"signShadow4",this.signShadow4);
         }
         addr80:
         return _loc1_;
      }
      
      private function _WorldMapLayer_ImageOutlineButton1_i() : ImageOutlineButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImageOutlineButton = new ImageOutlineButton();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.hasUpOutline = false;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr92);
            }
            _loc1_.addEventListener("click",this.__playfieldButton1_click);
            if(!_loc3_)
            {
               _loc1_.addEventListener("mouseOver",this.__playfieldButton1_mouseOver);
               if(_loc2_)
               {
                  _loc1_.id = "playfieldButton1";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr82);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr82:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr92);
            }
         }
         this.playfieldButton1 = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr92);
         }
         addr92:
         BindingManager.executeBindings(this,"playfieldButton1",this.playfieldButton1);
         return _loc1_;
      }
      
      public function __playfieldButton1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.onPlayfieldSelect(param1);
         }
      }
      
      public function __playfieldButton1_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.onPlayfieldOverHandler(param1);
         }
      }
      
      private function _WorldMapLayer_ImageOutlineButton2_i() : ImageOutlineButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImageOutlineButton = new ImageOutlineButton();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.hasUpOutline = false;
               if(_loc2_)
               {
               }
            }
            _loc1_.enabled = false;
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.__playfieldButton2_click);
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.addEventListener("mouseOver",this.__playfieldButton2_mouseOver);
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.id = "playfieldButton2";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr93);
            }
         }
         this.playfieldButton2 = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"playfieldButton2",this.playfieldButton2);
         return _loc1_;
      }
      
      public function __playfieldButton2_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.onPlayfieldSelect(param1);
         }
      }
      
      public function __playfieldButton2_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.onPlayfieldOverHandler(param1);
         }
      }
      
      private function _WorldMapLayer_ImageOutlineButton3_i() : ImageOutlineButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImageOutlineButton = new ImageOutlineButton();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(_loc3_)
            {
               _loc1_.hasUpOutline = false;
               if(_loc3_)
               {
               }
               §§goto(addr113);
            }
            _loc1_.enabled = false;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.addEventListener("click",this.__playfieldButton3_click);
               if(_loc3_)
               {
               }
               addr71:
               _loc1_.id = "playfieldButton3";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr86:
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr113);
                  }
               }
               this.playfieldButton3 = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr113);
               }
            }
            addr113:
            BindingManager.executeBindings(this,"playfieldButton3",this.playfieldButton3);
            return _loc1_;
         }
         _loc1_.addEventListener("mouseOver",this.__playfieldButton3_mouseOver);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr71);
         }
         §§goto(addr86);
      }
      
      public function __playfieldButton3_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onPlayfieldSelect(param1);
         }
      }
      
      public function __playfieldButton3_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.onPlayfieldOverHandler(param1);
         }
      }
      
      private function _WorldMapLayer_ImageOutlineButton4_i() : ImageOutlineButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImageOutlineButton = new ImageOutlineButton();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_worldMap";
            if(_loc2_ || _loc3_)
            {
               _loc1_.hasUpOutline = false;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.enabled = false;
                  if(_loc3_)
                  {
                  }
                  addr80:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr113);
                     }
                     §§goto(addr107);
                  }
               }
            }
            _loc1_.addEventListener("click",this.__playfieldButton4_click);
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.addEventListener("mouseOver",this.__playfieldButton4_mouseOver);
               if(!_loc3_)
               {
                  _loc1_.id = "playfieldButton4";
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr80);
            }
         }
         this.playfieldButton4 = _loc1_;
         if(_loc2_ || _loc3_)
         {
            addr107:
            BindingManager.executeBindings(this,"playfieldButton4",this.playfieldButton4);
            §§goto(addr113);
         }
         addr113:
         return _loc1_;
      }
      
      public function __playfieldButton4_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.onPlayfieldSelect(param1);
         }
      }
      
      public function __playfieldButton4_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onPlayfieldOverHandler(param1);
         }
      }
      
      private function _WorldMapLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 186;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 161;
               if(_loc3_)
               {
                  _loc1_.maxWidth = 186;
                  if(!_loc2_)
                  {
                     _loc1_.maxHeight = 161;
                     if(_loc3_)
                     {
                        _loc1_.left = 32;
                        if(_loc3_)
                        {
                           _loc1_.top = 30;
                           if(_loc2_)
                           {
                           }
                           addr77:
                           _loc1_.verticalCenter = "top";
                           if(!_loc2_)
                           {
                              _loc1_.gap = 10;
                              if(_loc3_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  _loc1_.horizontalCenter = "center";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr77);
                  }
                  addr113:
                  _loc1_.document = this;
                  §§goto(addr116);
               }
            }
            _loc1_.mxmlContent = [this._WorldMapLayer_LocaLabel1_i(),this._WorldMapLayer_LocaLabel2_i()];
            if(_loc3_)
            {
            }
            addr116:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr113);
            }
         }
         §§goto(addr113);
      }
      
      private function _WorldMapLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc2_)
            {
               _loc1_.width = 180;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr62);
            }
            addr52:
            _loc1_.maxWidth = 186;
            if(_loc3_ || Boolean(this))
            {
               addr62:
               _loc1_.styleName = "blueThirteenCenter";
               if(!(_loc2_ && _loc2_))
               {
                  addr72:
                  _loc1_.id = "titleLabel";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr99);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr94:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr104);
               }
               addr99:
               this.titleLabel = _loc1_;
               if(_loc3_)
               {
                  addr104:
                  BindingManager.executeBindings(this,"titleLabel",this.titleLabel);
               }
               return _loc1_;
            }
            §§goto(addr72);
         }
         _loc1_.height = 20;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr52);
         }
         §§goto(addr94);
      }
      
      private function _WorldMapLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 4;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr73);
         }
         _loc1_.maxWidth = 186;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "greyElevenCenter";
            if(_loc2_)
            {
               _loc1_.id = "flavourLabel";
               if(_loc2_)
               {
               }
               §§goto(addr78);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr73);
         }
         addr73:
         this.flavourLabel = _loc1_;
         if(_loc2_)
         {
            addr78:
            BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
         }
         return _loc1_;
      }
      
      public function ___WorldMapLayer_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bridge() : BriskImageDynaLib
      {
         return this._1380801655bridge;
      }
      
      public function set bridge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1380801655bridge;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1380801655bridge = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bridge",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get cityBuildings1() : BriskImageDynaLib
      {
         return this._1684811677cityBuildings1;
      }
      
      public function set cityBuildings1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684811677cityBuildings1;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1684811677cityBuildings1 = param1;
                  if(_loc3_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cityBuildings1",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr42);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cityBuildings2() : BriskImageDynaLib
      {
         return this._1684811678cityBuildings2;
      }
      
      public function set cityBuildings2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684811678cityBuildings2;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1684811678cityBuildings2 = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cityBuildings2",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get cityBuildings3() : BriskImageDynaLib
      {
         return this._1684811679cityBuildings3;
      }
      
      public function set cityBuildings3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684811679cityBuildings3;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1684811679cityBuildings3 = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cityBuildings3",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get cityBuildings4() : BriskImageDynaLib
      {
         return this._1684811680cityBuildings4;
      }
      
      public function set cityBuildings4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684811680cityBuildings4;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1684811680cityBuildings4 = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cityBuildings4",_loc2_,param1));
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get cityInactiveBackground2() : BriskImageDynaLib
      {
         return this._295396334cityInactiveBackground2;
      }
      
      public function set cityInactiveBackground2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._295396334cityInactiveBackground2;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._295396334cityInactiveBackground2 = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cityInactiveBackground2",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cityInactiveBackground3() : BriskImageDynaLib
      {
         return this._295396335cityInactiveBackground3;
      }
      
      public function set cityInactiveBackground3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._295396335cityInactiveBackground3;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._295396335cityInactiveBackground3 = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cityInactiveBackground3",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cityInactiveBackground4() : BriskImageDynaLib
      {
         return this._295396336cityInactiveBackground4;
      }
      
      public function set cityInactiveBackground4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._295396336cityInactiveBackground4;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._295396336cityInactiveBackground4 = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cityInactiveBackground4",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._949820541flavourLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     addr69:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._949820541flavourLabel = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr58);
         }
         §§goto(addr69);
      }
      
      [Bindable(event="propertyChange")]
      public function get playfieldButton1() : ImageOutlineButton
      {
         return this._11016679playfieldButton1;
      }
      
      public function set playfieldButton1(param1:ImageOutlineButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._11016679playfieldButton1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._11016679playfieldButton1 = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playfieldButton1",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get playfieldButton2() : ImageOutlineButton
      {
         return this._11016678playfieldButton2;
      }
      
      public function set playfieldButton2(param1:ImageOutlineButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._11016678playfieldButton2;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._11016678playfieldButton2 = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playfieldButton2",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get playfieldButton3() : ImageOutlineButton
      {
         return this._11016677playfieldButton3;
      }
      
      public function set playfieldButton3(param1:ImageOutlineButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._11016677playfieldButton3;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._11016677playfieldButton3 = param1;
                  if(_loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playfieldButton3",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get playfieldButton4() : ImageOutlineButton
      {
         return this._11016676playfieldButton4;
      }
      
      public function set playfieldButton4(param1:ImageOutlineButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._11016676playfieldButton4;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._11016676playfieldButton4 = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playfieldButton4",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollContentGroup() : Group
      {
         return this._188097779scrollContentGroup;
      }
      
      public function set scrollContentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._188097779scrollContentGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._188097779scrollContentGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollContentGroup",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get signShadow1() : BriskImageDynaLib
      {
         return this._1019799188signShadow1;
      }
      
      public function set signShadow1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1019799188signShadow1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1019799188signShadow1 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"signShadow1",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get signShadow2() : BriskImageDynaLib
      {
         return this._1019799189signShadow2;
      }
      
      public function set signShadow2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1019799189signShadow2;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1019799189signShadow2 = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"signShadow2",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get signShadow3() : BriskImageDynaLib
      {
         return this._1019799190signShadow3;
      }
      
      public function set signShadow3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1019799190signShadow3;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1019799190signShadow3 = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"signShadow3",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get signShadow4() : BriskImageDynaLib
      {
         return this._1019799191signShadow4;
      }
      
      public function set signShadow4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1019799191signShadow4;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1019799191signShadow4 = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"signShadow4",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get titleLabel() : LocaLabel
      {
         return this._1791483012titleLabel;
      }
      
      public function set titleLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1791483012titleLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1791483012titleLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"titleLabel",_loc2_,param1));
            }
         }
         addr63:
      }
   }
}

