package net.bigpoint.cityrama.view.common.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.events.StateChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.ImageOutlineButton;
   import spark.components.Button;
   import spark.skins.SparkSkin;
   
   public class ImageButtonSkin extends SparkSkin implements IStateClient2
   {
      private var _100313435image:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:Button;
      
      public function ImageButtonSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.mxmlContent = [this._ImageButtonSkin_BriskImageDynaLib1_i()];
                  if(_loc1_)
                  {
                     this.currentState = "up";
                     if(_loc1_ || Boolean(this))
                     {
                     }
                  }
               }
               states = [new State({
                  "name":"up",
                  "overrides":[]
               }),new State({
                  "name":"down",
                  "overrides":[]
               }),new State({
                  "name":"over",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
               addr59:
            }
            §§goto(addr97);
         }
         this.addEventListener("currentStateChange",this.___ImageButtonSkin_SparkSkin1_currentStateChange);
         if(_loc1_)
         {
            §§goto(addr59);
         }
         addr97:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(this))
            {
               return;
            }
         }
         addr58:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCurrentStateChange() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(currentState != "disabled")
            {
               if(_loc2_)
               {
                  TweenMax.to(this.image,0,{"colorMatrixFilter":{"saturation":1}});
               }
            }
         }
         var _loc1_:§--UNKNOWN--§ = currentState;
         if(!_loc3_)
         {
            §§push("up");
            if(_loc2_ || Boolean(_loc1_))
            {
               if(§§pop() === _loc1_)
               {
                  if(!_loc3_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                     }
                  }
                  else
                  {
                     addr368:
                     §§push(2);
                     if(!(_loc2_ || _loc2_))
                     {
                        addr395:
                     }
                  }
               }
               else
               {
                  §§push("over");
                  if(_loc3_)
                  {
                  }
                  addr385:
                  if(§§pop() === _loc1_)
                  {
                     addr387:
                     §§push(3);
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr395);
                     }
                  }
                  else
                  {
                     §§push(4);
                  }
               }
               §§goto(addr400);
            }
            if(§§pop() === _loc1_)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr400);
            }
            else
            {
               §§push("down");
               if(_loc2_ || _loc2_)
               {
                  if(§§pop() === _loc1_)
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr368);
                     }
                     §§goto(addr400);
                  }
                  else
                  {
                     §§push("disabled");
                  }
               }
               §§goto(addr385);
            }
         }
         §§push(1);
         if(_loc3_ && Boolean(this))
         {
            §§goto(addr395);
         }
         addr400:
         switch(§§pop())
         {
            case 0:
               §§push((this.hostComponent as ImageOutlineButton).hasUpOutline);
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        TweenMax.to(this.image,0,{"glowFilter":{
                           "color":this.getStyle("colorUp"),
                           "alpha":1,
                           "blurX":4,
                           "blurY":4,
                           "strength":4
                        }});
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        addr247:
                        TweenMax.to(this.image,0,{"glowFilter":{
                           "color":this.getStyle("colorDisabled"),
                           "alpha":1,
                           "blurX":4,
                           "blurY":4,
                           "strength":4
                        }});
                        if(_loc3_)
                        {
                        }
                     }
                     addr295:
                     TweenMax.to(this.image,0,{"colorMatrixFilter":{"saturation":0}});
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     break;
                  }
                  TweenMax.to(this.image,0,{"glowFilter":{
                     "color":0,
                     "alpha":0,
                     "blurX":0,
                     "blurY":0,
                     "strength":0
                  }});
                  if(_loc3_)
                  {
                     addr232:
                     break;
                     addr211:
                  }
                  break;
               }
               addr104:
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     TweenMax.to(this.image,0,{"glowFilter":{
                        "color":this.getStyle("colorOver"),
                        "alpha":1,
                        "blurX":4,
                        "blurY":4,
                        "strength":4
                     }});
                     if(_loc3_ && _loc2_)
                     {
                        §§goto(addr247);
                     }
                  }
                  break;
               }
               TweenMax.to(this.image,0,{"glowFilter":{
                  "color":0,
                  "alpha":0,
                  "blurX":0,
                  "blurY":0,
                  "strength":0
               }});
               if(_loc3_)
               {
                  TweenMax.to(this.image,0,{"glowFilter":{
                     "color":this.getStyle("colorDown"),
                     "alpha":1,
                     "blurX":4,
                     "blurY":4,
                     "strength":4
                  }});
                  addr182:
                  if(!_loc3_)
                  {
                     §§goto(addr211);
                  }
               }
               break;
               addr269:
               §§goto(addr295);
            case 1:
               §§push((this.hostComponent as ImageOutlineButton).hasOverOutline);
               if(!_loc3_)
               {
                  §§goto(addr104);
               }
               else
               {
                  addr239:
                  if(!§§pop())
                  {
                     TweenMax.to(this.image,0,{"glowFilter":{
                        "color":0,
                        "alpha":0,
                        "blurX":0,
                        "blurY":0,
                        "strength":0
                     }});
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     break;
                  }
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr247);
                  }
               }
               §§goto(addr295);
            case 2:
               §§push((this.hostComponent as ImageOutlineButton).hasDownOutline);
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!§§pop())
                  {
                     TweenMax.to(this.image,0,{"glowFilter":{
                        "color":0,
                        "alpha":0,
                        "blurX":0,
                        "blurY":0,
                        "strength":0
                     }});
                     if(_loc3_)
                     {
                     }
                     break;
                  }
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr182);
                  }
                  §§goto(addr269);
                  §§goto(addr232);
               }
               else
               {
                  §§goto(addr239);
               }
            case 3:
               §§goto(addr239);
               §§push((this.hostComponent as ImageOutlineButton).hasDisabledOutline);
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.commitProperties();
            if(_loc1_)
            {
            }
            §§goto(addr26);
         }
         this.handleCurrentStateChange();
         addr26:
      }
      
      private function _ImageButtonSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "image";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr85);
         }
         this.image = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            BindingManager.executeBindings(this,"image",this.image);
         }
         addr85:
         return _loc1_;
      }
      
      public function ___ImageButtonSkin_SparkSkin1_currentStateChange(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCurrentStateChange();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._100313435image;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._100313435image = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : Button
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:Button) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._213507019hostComponent = param1;
         if(_loc3_)
         {
            §§goto(addr53);
         }
         addr72:
      }
   }
}

