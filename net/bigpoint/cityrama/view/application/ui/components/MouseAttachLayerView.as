package net.bigpoint.cityrama.view.application.ui.components
{
   import com.greensock.TweenMax;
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
   import mx.core.FlexGlobals;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import spark.components.Group;
   import spark.core.SpriteVisualElement;
   
   public class MouseAttachLayerView extends Group
   {
      private static const MAX_ITEMS:uint = 35;
      
      private static const POSITION_THRESHOLD:uint = 20;
      
      private static const LIFETIME:Number = 0.2;
      
      private static const START_ALPHA:Number = 0.5;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         MAX_ITEMS = 35;
         if(_loc2_)
         {
            POSITION_THRESHOLD = 20;
            if(_loc2_ || _loc1_)
            {
               LIFETIME = 0.2;
               if(_loc1_ && _loc1_)
               {
               }
            }
            START_ALPHA = 0.5;
         }
      }
      
      private var _1811405775iconToMouse:BriskImageDynaLib;
      
      private var _586353301mouseTail:SpriteVisualElement;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _play:Boolean;
      
      private var _oldPos:Point;
      
      private var _tint:uint;
      
      public function MouseAttachLayerView()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this._oldPos = new Point();
            if(!_loc2_)
            {
               super();
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr63);
            }
         }
         mx_internal::_document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr63);
         }
         addr63:
         this.mxmlContent = [this._MouseAttachLayerView_SpriteVisualElement1_i(),this._MouseAttachLayerView_BriskImageDynaLib1_i()];
      }
      
      private static function completeMove(param1:Sprite) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.visible = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(param1)
               {
                  if(_loc2_ || param1)
                  {
                     if(!FlexGlobals.topLevelApplication.stage.hasEventListener(MouseEvent.MOUSE_MOVE))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr73:
                  }
               }
               else if(FlexGlobals.topLevelApplication.stage.hasEventListener(MouseEvent.MOUSE_MOVE))
               {
                  if(_loc2_ || param1)
                  {
                  }
               }
               §§goto(addr96);
            }
            FlexGlobals.topLevelApplication.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler,false);
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr73);
            }
            §§goto(addr96);
         }
         FlexGlobals.topLevelApplication.stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
         addr96:
      }
      
      private function mouseMoveHandler(param1:MouseEvent) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Bitmap = null;
         var _loc3_:BitmapData = null;
         var _loc4_:Sprite = null;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(Boolean(FlexGlobals.topLevelApplication.stage));
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(§§pop());
               if(_loc5_ || Boolean(param1))
               {
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§pop();
                        addr184:
                        if(_loc5_)
                        {
                           §§push(this.visible);
                           if(_loc5_)
                           {
                           }
                           addr249:
                           §§push(§§pop());
                        }
                        §§push(this.mouseTail.numChildren < MAX_ITEMS);
                        if(!(_loc6_ && Boolean(this)))
                        {
                           addr204:
                           §§push(§§pop());
                           if(!_loc6_)
                           {
                              §§push(§§pop());
                              if(_loc5_)
                              {
                                 addr211:
                                 if(§§pop())
                                 {
                                    if(_loc5_ || Boolean(_loc2_))
                                    {
                                    }
                                 }
                                 §§goto(addr249);
                              }
                           }
                           addr240:
                           §§push(§§pop());
                           if(!(_loc6_ && Boolean(_loc3_)))
                           {
                              §§goto(addr249);
                           }
                           §§pop();
                           §§goto(addr406);
                        }
                        addr277:
                        if(§§pop())
                        {
                           if(_loc5_ || Boolean(param1))
                           {
                           }
                           §§goto(addr400);
                        }
                        §§goto(addr392);
                     }
                     addr132:
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§push(this.iconToMouse);
                           if(!_loc6_)
                           {
                              §§pop().x = Math.min(FlexGlobals.topLevelApplication.stage.mouseX,this.width - this.iconToMouse.width);
                              if(_loc5_)
                              {
                                 §§push(this.iconToMouse);
                                 if(!_loc6_)
                                 {
                                    §§pop().y = Math.min(FlexGlobals.topLevelApplication.stage.mouseY,this.height - this.iconToMouse.height);
                                    if(_loc5_)
                                    {
                                       addr173:
                                       §§push(this.iconToMouse);
                                       if(_loc6_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr287);
                              }
                              addr227:
                              §§push(Math.abs(this._oldPos.x - this.iconToMouse.x) < POSITION_THRESHOLD);
                              if(!_loc6_)
                              {
                                 §§goto(addr240);
                              }
                              §§goto(addr277);
                           }
                           §§push(§§pop().numChildren);
                           if(§§pop().numChildren)
                           {
                              §§pop();
                              if(_loc5_)
                              {
                              }
                           }
                           §§goto(addr204);
                        }
                        §§goto(addr184);
                     }
                     §§goto(addr204);
                  }
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(this._oldPos.x == FlexGlobals.topLevelApplication.stage.mouseX);
                        if(_loc5_)
                        {
                           §§push(!§§pop());
                           if(!(_loc6_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(!(_loc6_ && Boolean(this)))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc5_ || Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr184);
                                 }
                                 §§goto(addr132);
                              }
                              §§goto(addr211);
                           }
                           §§pop();
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              §§push(this._oldPos.y == FlexGlobals.topLevelApplication.stage.mouseY);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 §§push(!§§pop());
                                 if(_loc6_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                              §§goto(addr132);
                           }
                        }
                     }
                     §§goto(addr173);
                  }
                  §§goto(addr204);
               }
               if(§§pop())
               {
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr204);
                  }
               }
               §§goto(addr184);
            }
            §§pop();
            if(!(_loc6_ && Boolean(this)))
            {
               §§goto(addr227);
            }
            §§goto(addr204);
         }
         addr287:
         _loc2_ = §§pop().getChildAt(0) as Bitmap;
         _loc3_ = _loc2_.bitmapData.clone();
         _loc4_ = new Sprite();
         _loc4_.addChild(new Bitmap(_loc3_));
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            TweenMax.to(_loc4_,0,{"colorTransform":{
               "tint":this._tint,
               "tintAmount":1
            }});
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               _loc4_.x = this.iconToMouse.x;
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  _loc4_.y = this.iconToMouse.y;
                  if(!(_loc6_ && Boolean(this)))
                  {
                     _loc4_.alpha = START_ALPHA;
                     if(_loc6_ && Boolean(_loc2_))
                     {
                     }
                  }
                  this.mouseTail.addChild(_loc4_);
                  if(_loc5_)
                  {
                  }
               }
               TweenMax.to(_loc4_,LIFETIME,{
                  "autoAlpha":0,
                  "onComplete":completeMove,
                  "onCompleteParams":[_loc4_]
               });
            }
         }
         addr392:
         this._oldPos.x = this.iconToMouse.x;
         if(_loc5_)
         {
            addr400:
            this._oldPos.y = this.iconToMouse.y;
            §§goto(addr406);
         }
         addr406:
         if(!(_loc6_ && Boolean(this)))
         {
            §§push(Math.abs(this._oldPos.y - this.iconToMouse.y) < POSITION_THRESHOLD);
         }
         this.iconToMouse;
      }
      
      public function setItem(param1:BriskDynaVo, param2:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            this.iconToMouse.briskDynaVo = param1;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr47);
         }
         this._tint = param2;
         if(_loc4_)
         {
            this.mouseMoveHandler(null);
         }
         addr47:
      }
      
      private function _MouseAttachLayerView_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.initialized(this,"mouseTail");
                  if(_loc3_)
                  {
                     this.mouseTail = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"mouseTail",this.mouseTail);
            }
         }
         return _loc1_;
      }
      
      private function _MouseAttachLayerView_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.id = "iconToMouse";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr49:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr54:
                  this.iconToMouse = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr70);
               }
               BindingManager.executeBindings(this,"iconToMouse",this.iconToMouse);
               §§goto(addr70);
            }
            addr70:
            return _loc1_;
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get iconToMouse() : BriskImageDynaLib
      {
         return this._1811405775iconToMouse;
      }
      
      public function set iconToMouse(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1811405775iconToMouse;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1811405775iconToMouse = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconToMouse",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get mouseTail() : SpriteVisualElement
      {
         return this._586353301mouseTail;
      }
      
      public function set mouseTail(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._586353301mouseTail;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mouseTail",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._586353301mouseTail = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr63:
      }
   }
}

