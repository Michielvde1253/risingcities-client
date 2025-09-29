package net.bigpoint.cityrama.view.quest.ui.skin
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.components.Group;
   import spark.components.VScrollBar;
   import spark.skins.SparkSkin;
   
   public class QuestVbarSkin extends SparkSkin implements IStateClient2
   {
      private var _853009829decrementButton:DynamicImageButton;
      
      private var _454226047incrementButton:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:VScrollBar;
      
      public function QuestVbarSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.mxmlContent = [this._QuestVbarSkin_Group1_c(),this._QuestVbarSkin_Group2_c()];
                  if(_loc1_)
                  {
                  }
                  §§goto(addr96);
               }
            }
            this.currentState = "normal";
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr96);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"inactive",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr96:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
               §§goto(addr44);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function _QuestVbarSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 16;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._QuestVbarSkin_DynamicImageButton1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
            }
         }
         addr68:
         return _loc1_;
      }
      
      private function _QuestVbarSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.verticalCenter = 2;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            addr56:
            _loc1_.styleName = "sideListScrollUp";
            if(!_loc3_)
            {
               _loc1_.id = "decrementButton";
               if(_loc2_)
               {
               }
               addr83:
               this.decrementButton = _loc1_;
               if(!_loc3_)
               {
                  addr88:
                  BindingManager.executeBindings(this,"decrementButton",this.decrementButton);
               }
               §§goto(addr94);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr94:
                  return _loc1_;
               }
            }
            §§goto(addr83);
         }
         _loc1_.visible = true;
         if(!_loc3_)
         {
            §§goto(addr56);
         }
         §§goto(addr88);
      }
      
      private function _QuestVbarSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 16;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.bottom = 0;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr80:
               _loc1_.document = this;
            }
            §§goto(addr83);
         }
         _loc1_.mxmlContent = [this._QuestVbarSkin_DynamicImageButton2_i()];
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr80);
               }
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _QuestVbarSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 2;
               if(_loc3_)
               {
                  _loc1_.visible = true;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr90);
               }
               §§goto(addr84);
            }
            §§goto(addr79);
         }
         _loc1_.styleName = "sideListScrollDown";
         if(_loc3_)
         {
            _loc1_.id = "incrementButton";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr79:
            this.incrementButton = _loc1_;
            if(!_loc2_)
            {
               addr84:
               BindingManager.executeBindings(this,"incrementButton",this.incrementButton);
            }
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get decrementButton() : DynamicImageButton
      {
         return this._853009829decrementButton;
      }
      
      public function set decrementButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._853009829decrementButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"decrementButton",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._853009829decrementButton = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get incrementButton() : DynamicImageButton
      {
         return this._454226047incrementButton;
      }
      
      public function set incrementButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._454226047incrementButton;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._454226047incrementButton = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"incrementButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : VScrollBar
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:VScrollBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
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

