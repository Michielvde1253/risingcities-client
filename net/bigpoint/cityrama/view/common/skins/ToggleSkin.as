package net.bigpoint.cityrama.view.common.skins
{
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.StateChangeEvent;
   import mx.states.State;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import spark.components.ToggleButton;
   import spark.core.SpriteVisualElement;
   import spark.skins.SparkSkin;
   
   public class ToggleSkin extends SparkSkin implements IStateClient2
   {
      private var _367345007buttonContainer:SpriteVisualElement;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _colorUp:uint;
      
      private var _colorOver:uint;
      
      private var _colorSelected:uint;
      
      private var _colorDisabled:uint;
      
      private var _buttonSprite:Sprite;
      
      private var _buttonBlend:Sprite;
      
      private var _buttonBase:Sprite;
      
      private var _buttonSpriteClazz:Class;
      
      private var _buttonSpriteChanged:Boolean = false;
      
      private var _blinking:Boolean = false;
      
      private var _libLoaded:Boolean = false;
      
      private var _libLoadingProgress:Boolean = false;
      
      private var definitionNameBase:String;
      
      private var dynalibName:String;
      
      private var iconNameToggleUp:String;
      
      private var iconNameToggleDown:String;
      
      private var _buttonIconToggleUp:Bitmap = null;
      
      private var _buttonIconToggleDown:Bitmap = null;
      
      private var _currentIcon:Bitmap = null;
      
      private var _213507019hostComponent:ToggleButton;
      
      public function ToggleSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.mxmlContent = [this._ToggleSkin_SpriteVisualElement1_i()];
                  if(_loc1_)
                  {
                     this.currentState = "up";
                     if(!_loc2_)
                     {
                        this.addEventListener("currentStateChange",this.___ToggleSkin_SparkSkin1_currentStateChange);
                        if(_loc1_)
                        {
                        }
                     }
                  }
               }
               this.addEventListener("initialize",this.___ToggleSkin_SparkSkin1_initialize);
               if(_loc1_ || _loc2_)
               {
                  states = [new State({
                     "name":"up",
                     "overrides":[]
                  }),new State({
                     "name":"over",
                     "stateGroups":["overStates"],
                     "overrides":[]
                  }),new State({
                     "name":"down",
                     "stateGroups":["downStates"],
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "stateGroups":["disabledStates"],
                     "overrides":[]
                  }),new State({
                     "name":"upAndSelected",
                     "stateGroups":["selectedUpStates","selectedStates"],
                     "overrides":[]
                  }),new State({
                     "name":"overAndSelected",
                     "stateGroups":["overStates","selectedStates"],
                     "overrides":[]
                  }),new State({
                     "name":"downAndSelected",
                     "stateGroups":["downStates","selectedStates"],
                     "overrides":[]
                  }),new State({
                     "name":"disabledAndSelected",
                     "stateGroups":["disabledStates","selectedUpStates","selectedStates"],
                     "overrides":[]
                  })];
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr36);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         addr36:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            focusEnabled = false;
            if(!_loc2_)
            {
               this.definitionNameBase = getStyle("definitionNameBase");
               if(_loc1_)
               {
                  this.dynalibName = getStyle("dynalibName");
                  if(_loc1_ || _loc2_)
                  {
                     this.iconNameToggleUp = getStyle("iconNameToggleUp");
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr69);
               }
               this.iconNameToggleDown = getStyle("iconNameToggleDown");
               if(_loc1_)
               {
               }
               §§goto(addr69);
            }
         }
         this.createButton();
         addr69:
      }
      
      override public function styleChanged(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.styleChanged(param1);
            if(!(_loc2_ && _loc2_))
            {
               this._colorUp = getStyle("colorUp");
               if(_loc3_)
               {
                  this._colorOver = getStyle("colorOver");
                  if(!_loc2_)
                  {
                     this._colorSelected = getStyle("colorSelected");
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr101);
                  }
                  addr94:
                  this.iconNameToggleDown = getStyle("iconNameToggleDown");
                  if(_loc3_)
                  {
                  }
                  §§goto(addr101);
               }
            }
            this._colorDisabled = getStyle("colorDisabled");
            if(_loc3_)
            {
               this.definitionNameBase = getStyle("definitionNameBase");
               if(_loc2_)
               {
               }
               §§goto(addr101);
            }
            this.dynalibName = getStyle("dynalibName");
            if(_loc3_)
            {
            }
            §§goto(addr101);
         }
         this.iconNameToggleUp = getStyle("iconNameToggleUp");
         if(_loc3_)
         {
            §§goto(addr94);
         }
         addr101:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.commitProperties();
            if(_loc1_)
            {
               if(this.buttonContainer)
               {
                  if(_loc1_ || _loc2_)
                  {
                     if(this._buttonSpriteChanged)
                     {
                        if(_loc1_)
                        {
                        }
                        addr63:
                        this._buttonSprite = null;
                     }
                  }
                  this._buttonSpriteChanged = false;
                  if(_loc1_ || _loc2_)
                  {
                     §§goto(addr63);
                  }
               }
            }
         }
      }
      
      private function createButton(param1:Event = null) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:Array = null;
         var _loc5_:* = null;
         var _loc2_:FileRuntimeLoadServiceDynamic = FileRuntimeLoadServiceDynamic.getInstance();
         if(!_loc7_)
         {
            §§push(_loc2_.libAllReadyLoaded(this.dynalibName));
            if(!_loc7_)
            {
               if(!§§pop())
               {
                  addr87:
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§push(this._libLoadingProgress);
                  }
                  this._libLoadingProgress = false;
               }
               else
               {
                  this._libLoaded = true;
                  if(_loc6_ || Boolean(param1))
                  {
                     §§goto(addr87);
                  }
               }
               if(this._libLoaded)
               {
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     _loc2_.removeEventListener(this.iconNameToggleUp + "ToggleButtonNotification",this.createButton);
                  }
               }
               var _loc3_:Class = ApplicationDomain.currentDomain.getDefinition(this.definitionNameBase) as Class;
               if(_loc6_)
               {
                  §§push(Boolean(this._buttonSprite));
                  if(!_loc7_)
                  {
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           §§pop();
                           if(_loc6_ || Boolean(this))
                           {
                              §§push(_loc3_ is this._buttonSpriteClazz);
                              if(_loc7_)
                              {
                              }
                           }
                           this._currentIcon = new Bitmap();
                           addr281:
                           if(!_loc7_)
                           {
                              addr294:
                              this._buttonBase.addChild(this._currentIcon);
                              if(_loc6_)
                              {
                                 §§goto(addr301);
                              }
                           }
                        }
                     }
                     addr143:
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           this._buttonSpriteClazz = _loc3_;
                           if(!_loc7_)
                           {
                              this._buttonSpriteChanged = true;
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 addr190:
                                 this._buttonSprite = Sprite(new this._buttonSpriteClazz());
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    this.buttonContainer.addChild(this._buttonSprite);
                                    if(_loc7_)
                                    {
                                    }
                                    §§goto(addr301);
                                 }
                                 addr243:
                                 this.buttonContainer.width = this._buttonSprite.width;
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    this._buttonIconToggleUp = _loc2_.getBitmap(this.dynalibName,this.iconNameToggleUp);
                                    if(_loc7_)
                                    {
                                    }
                                    §§goto(addr281);
                                 }
                                 §§goto(addr294);
                              }
                           }
                           this._buttonIconToggleDown = _loc2_.getBitmap(this.dynalibName,this.iconNameToggleDown);
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              §§goto(addr281);
                           }
                           §§goto(addr301);
                        }
                        this._buttonBlend = this._buttonSprite.getChildByName("blend") as Sprite;
                        if(!_loc7_)
                        {
                           this._buttonBase = this._buttonSprite.getChildByName("base") as Sprite;
                           if(_loc6_)
                           {
                           }
                        }
                        this.buttonContainer.height = this._buttonSprite.height;
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           §§goto(addr243);
                        }
                        §§goto(addr294);
                     }
                     else if(this._buttonSprite)
                     {
                        if(_loc6_ || Boolean(_loc2_))
                        {
                           §§goto(addr190);
                        }
                        §§goto(addr301);
                     }
                     else
                     {
                        this._buttonSpriteClazz = _loc3_;
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           §§goto(addr190);
                        }
                     }
                  }
                  §§goto(addr143);
                  §§push(!§§pop());
               }
               this.animateButton(currentState);
               addr301:
               this._currentIcon.bitmapData = this._buttonIconToggleUp.bitmapData;
               if(_loc7_)
               {
               }
               return;
            }
            if(§§pop())
            {
               if(_loc6_)
               {
               }
            }
            this._libLoadingProgress = true;
            if(_loc6_)
            {
               _loc4_ = [this.dynalibName];
               _loc5_ = this.iconNameToggleUp + "ToggleButtonNotification";
               if(!_loc7_)
               {
                  _loc2_.addEventListener(_loc5_,this.createButton);
                  if(_loc7_)
                  {
                  }
                  §§goto(addr75);
               }
               _loc2_.checkSWFArrayLoaded(_loc4_,_loc5_);
               addr75:
               return;
            }
            §§goto(addr87);
         }
      }
      
      private function currentStateChangeHandler(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.animateButton(param1.newState);
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super.updateDisplayList(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         if(this._buttonSprite)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr46);
            }
         }
         addr46:
         this._buttonSprite.width = param1;
         if(_loc4_ || Boolean(param1))
         {
            this._buttonSprite.height = param2;
         }
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.measure();
            if(_loc2_ || _loc2_)
            {
               if(this._buttonSprite)
               {
                  if(_loc2_ || _loc2_)
                  {
                     if(this.measuredWidth == 0)
                     {
                        if(_loc2_)
                        {
                           this.measuredWidth = this._buttonSprite.width;
                           if(_loc1_ && _loc2_)
                           {
                           }
                        }
                        addr78:
                        this.measuredHeight = this._buttonSprite.height;
                     }
                  }
               }
               §§goto(addr83);
            }
         }
         if(this.measuredHeight == 0)
         {
            if(!_loc1_)
            {
               §§goto(addr78);
            }
         }
         addr83:
      }
      
      private function animateButton(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            if(this._libLoaded == false)
            {
               if(_loc4_)
               {
               }
            }
            var _loc2_:* = param1;
            if(!_loc4_)
            {
               §§push("over");
               if(!_loc4_)
               {
                  §§push(_loc2_);
                  if(_loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(0);
                           if(!_loc3_)
                           {
                              addr308:
                           }
                        }
                        else
                        {
                           addr236:
                           §§push(1);
                           if(!(_loc3_ || _loc3_))
                           {
                              addr262:
                           }
                        }
                     }
                     else
                     {
                        §§push("down");
                        if(_loc4_)
                        {
                        }
                        addr271:
                        §§push(_loc2_);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           addr279:
                           if(§§pop() === §§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§push(3);
                                 if(_loc4_)
                                 {
                                    addr361:
                                 }
                              }
                           }
                           else
                           {
                              §§push("disabledAndSelected");
                              if(_loc3_ || Boolean(this))
                              {
                                 addr294:
                                 §§push(_loc2_);
                                 if(!_loc4_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§push(4);
                                          if(_loc3_)
                                          {
                                             §§goto(addr308);
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push("upAndSelected");
                                       if(_loc3_ || Boolean(param1))
                                       {
                                          §§push(_loc2_);
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_ || _loc3_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push("overAndSelected");
                                    if(_loc3_)
                                    {
                                       §§push(_loc2_);
                                       if(_loc4_ && Boolean(_loc2_))
                                       {
                                       }
                                       addr364:
                                       if(§§pop() !== §§pop())
                                       {
                                          §§push(8);
                                       }
                                    }
                                 }
                              }
                              addr363:
                              §§goto(addr364);
                              §§push(_loc2_);
                           }
                           addr365:
                           §§push(7);
                           if(!_loc4_)
                           {
                              addr368:
                           }
                        }
                     }
                     §§goto(addr373);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(6);
                        if(!_loc4_)
                        {
                           §§goto(addr361);
                        }
                        else
                        {
                           §§goto(addr368);
                        }
                     }
                     §§goto(addr373);
                  }
                  else
                  {
                     §§goto(addr363);
                     §§push("downAndSelected");
                  }
                  §§goto(addr365);
               }
               §§push(_loc2_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§goto(addr236);
                     }
                     else
                     {
                        addr254:
                        §§push(2);
                        if(!(_loc3_ || Boolean(_loc2_)))
                        {
                           §§goto(addr368);
                        }
                     }
                     §§goto(addr262);
                  }
                  else
                  {
                     §§push("up");
                     if(!_loc4_)
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_)
                              {
                                 §§goto(addr254);
                              }
                           }
                           else
                           {
                              §§push("disabled");
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr271);
                              }
                           }
                           §§goto(addr365);
                        }
                     }
                     §§goto(addr294);
                  }
               }
               §§goto(addr279);
            }
            §§push(5);
            if(_loc3_)
            {
            }
            addr373:
            switch(§§pop())
            {
               case 0:
                  TweenMax.to(this._buttonBlend,0.1,{"colorTransform":{
                     "tint":this._colorOver,
                     "tintAmount":1
                  }});
                  if(_loc3_ || _loc3_)
                  {
                     break;
                  }
                  addr96:
                  this._currentIcon.bitmapData = this._buttonIconToggleUp.bitmapData;
                  if(_loc3_)
                  {
                     addr104:
                     break;
                  }
                  addr143:
                  break;
               case 1:
                  TweenMax.to(this._buttonBlend,0.1,{"colorTransform":{
                     "tint":this._colorSelected,
                     "tintAmount":1
                  }});
                  if(_loc3_)
                  {
                     this._currentIcon.bitmapData = this._buttonIconToggleDown.bitmapData;
                     if(_loc3_)
                     {
                        break;
                     }
                     §§goto(addr104);
                  }
                  break;
               case 2:
                  TweenMax.to(this._buttonBlend,0.1,{"colorTransform":{
                     "tint":this._colorUp,
                     "tintAmount":1
                  }});
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr96);
                  }
                  §§goto(addr104);
               case 3:
                  TweenMax.to(this._buttonBlend,0.1,{"colorTransform":{
                     "tint":this._colorDisabled,
                     "tintAmount":1
                  }});
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     break;
                  }
                  addr168:
                  break;
               case 4:
                  TweenMax.to(this._buttonBlend,0.1,{"colorTransform":{
                     "tint":this._colorDisabled,
                     "tintAmount":1
                  }});
                  if(_loc3_)
                  {
                     §§goto(addr143);
                  }
                  break;
               case 5:
                  TweenMax.to(this._buttonBlend,0.1,{"colorTransform":{
                     "tint":this._colorSelected,
                     "tintAmount":1
                  }});
                  if(!_loc4_)
                  {
                     this._currentIcon.bitmapData = this._buttonIconToggleDown.bitmapData;
                     if(!_loc4_)
                     {
                        §§goto(addr168);
                     }
                  }
                  addr199:
                  this._currentIcon.bitmapData = this._buttonIconToggleUp.bitmapData;
                  if(!_loc4_)
                  {
                     addr207:
                  }
                  break;
               case 6:
                  break;
               case 7:
                  TweenMax.to(this._buttonBlend,0.1,{"colorTransform":{
                     "tint":this._colorUp,
                     "tintAmount":1
                  }});
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr199);
                  }
                  §§goto(addr207);
            }
            return;
         }
      }
      
      private function _ToggleSkin_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!_loc2_)
         {
            _loc1_.initialized(this,"buttonContainer");
            if(!_loc2_)
            {
               this.buttonContainer = _loc1_;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr49);
         }
         BindingManager.executeBindings(this,"buttonContainer",this.buttonContainer);
         addr49:
         return _loc1_;
      }
      
      public function ___ToggleSkin_SparkSkin1_currentStateChange(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.currentStateChangeHandler(param1);
         }
      }
      
      public function ___ToggleSkin_SparkSkin1_initialize(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.init();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonContainer() : SpriteVisualElement
      {
         return this._367345007buttonContainer;
      }
      
      public function set buttonContainer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._367345007buttonContainer;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._367345007buttonContainer = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonContainer",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ToggleButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

