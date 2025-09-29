package net.bigpoint.cityrama.view.common.skins
{
   import flash.display.MovieClip;
   import flash.filters.DropShadowFilter;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import spark.components.Group;
   import spark.core.SpriteVisualElement;
   import spark.skins.SparkSkin;
   
   public class ToolTipBorderSkin extends SparkSkin
   {
      private var _1705322899backgroundSprite:SpriteVisualElement;
      
      private var _809612678contentGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ToolTipBorder;
      
      public function ToolTipBorderSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               addr58:
               this.mxmlContent = [this._ToolTipBorderSkin_SpriteVisualElement1_i(),this._ToolTipBorderSkin_Group1_i()];
               if(!(_loc1_ && _loc2_))
               {
                  addr72:
                  this.addEventListener("creationComplete",this.___ToolTipBorderSkin_SparkSkin1_creationComplete);
               }
            }
            §§goto(addr77);
         }
         this.percentWidth = 100;
         if(!_loc1_)
         {
            this.percentHeight = 100;
            if(_loc2_)
            {
               §§goto(addr58);
            }
            addr77:
            return;
         }
         §§goto(addr72);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function addBackground() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MovieClip = new TooltipAsset();
         if(_loc2_ || _loc2_)
         {
            this.backgroundSprite.addChild(_loc1_);
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.width = this.backgroundSprite.width;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.height = this.backgroundSprite.height;
                  if(_loc2_)
                  {
                     _loc1_.alpha = 0.95;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr86);
         }
         _loc1_.filters = [new DropShadowFilter(2,90,0,1,6,6,0.8,1)];
         addr86:
      }
      
      private function _ToolTipBorderSkin_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.bottom = 2;
                  if(!_loc3_)
                  {
                     _loc1_.right = 2;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               _loc1_.initialized(this,"backgroundSprite");
               if(!_loc3_)
               {
                  this.backgroundSprite = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"backgroundSprite",this.backgroundSprite);
         }
         return _loc1_;
      }
      
      private function _ToolTipBorderSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "contentGroup";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
            }
            this.contentGroup = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
            }
         }
         return _loc1_;
      }
      
      public function ___ToolTipBorderSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.addBackground();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundSprite() : SpriteVisualElement
      {
         return this._1705322899backgroundSprite;
      }
      
      public function set backgroundSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1705322899backgroundSprite;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundSprite",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1705322899backgroundSprite = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._809612678contentGroup = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ToolTipBorder
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ToolTipBorder) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
      }
   }
}

