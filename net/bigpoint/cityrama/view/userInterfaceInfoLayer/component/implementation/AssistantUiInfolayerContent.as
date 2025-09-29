package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AssistantUiInfolayerContentVo;
   import spark.components.VGroup;
   
   public class AssistantUiInfolayerContent extends AbstractUIInfolayerComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         _skinParts = {
            "backgroundGroup":true,
            "topInformation":true,
            "header":true,
            "headerIcon":true,
            "contentGroup":false
         };
      }
      
      private var _178889435infotext:LocaLabel;
      
      private var _500208440timerComponent:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _implementationData:AssistantUiInfolayerContentVo;
      
      public function AssistantUiInfolayerContent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ && _loc2_)
               {
               }
               addr63:
               this.width = 230;
               if(!(_loc1_ && Boolean(this)))
               {
                  addr73:
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._AssistantUiInfolayerContent_Array1_c);
               }
            }
            return;
         }
         this.maxWidth = 230;
         if(_loc2_)
         {
            §§goto(addr63);
         }
         §§goto(addr73);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!(param1 is AbstractUIInfolayerContentVo))
            {
               throw new ArgumentError("Wrong Vo for this component use AssistantUiInfolayerContentVo " + this);
            }
            if(!_loc3_)
            {
               this._implementationData = param1 as AssistantUiInfolayerContentVo;
               if(_loc3_)
               {
               }
               addr40:
            }
            §§goto(addr47);
         }
         super.data = param1;
         if(_loc2_)
         {
            §§goto(addr40);
         }
         addr47:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(Boolean(this._implementationData));
            if(_loc2_ || _loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr39);
            }
            §§pop();
            if(!_loc3_)
            {
               addr39:
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.infotext.text = this._implementationData.infoText;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr100);
                  }
                  this.timerComponent.data = this._implementationData.runtimeVo;
                  if(_loc3_)
                  {
                  }
               }
               super.commitProperties();
               addr100:
               return;
               §§push(_dirty);
            }
         }
         headerIcon.includeInLayout = headerIcon.visible = false;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr39);
         }
         §§goto(addr100);
      }
      
      private function _AssistantUiInfolayerContent_Array1_c() : Array
      {
         return [this._AssistantUiInfolayerContent_VGroup1_c()];
      }
      
      private function _AssistantUiInfolayerContent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.paddingLeft = 6;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.paddingRight = 6;
                     if(!_loc3_)
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr107);
               }
               addr99:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr107);
            }
            _loc1_.gap = 6;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._AssistantUiInfolayerContent_LocaLabel1_i(),this._AssistantUiInfolayerContent_BriskImageDynaLib1_c(),this._AssistantUiInfolayerContent_TimerBarComponent1_i()];
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr107);
            }
            §§goto(addr99);
         }
         _loc1_.document = this;
         addr107:
         return _loc1_;
      }
      
      private function _AssistantUiInfolayerContent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "infoLabel";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 90;
               if(_loc2_ || _loc2_)
               {
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr93);
               }
               this.infotext = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr93);
            }
            _loc1_.percentHeight = 100;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr93);
         }
         _loc1_.id = "infotext";
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr66);
         }
         addr93:
         BindingManager.executeBindings(this,"infotext",this.infotext);
         return _loc1_;
      }
      
      private function _AssistantUiInfolayerContent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.percentWidth = 90;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _AssistantUiInfolayerContent_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc2_)
         {
            _loc1_.showBoostButton = false;
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.activeTimer = false;
         if(!_loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.id = "timerComponent";
         if(_loc2_ || _loc3_)
         {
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
            this.timerComponent = _loc1_;
            if(_loc2_)
            {
               §§goto(addr73);
            }
         }
         addr73:
         BindingManager.executeBindings(this,"timerComponent",this.timerComponent);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get infotext() : LocaLabel
      {
         return this._178889435infotext;
      }
      
      public function set infotext(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._178889435infotext;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._178889435infotext = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infotext",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerComponent() : TimerBarComponent
      {
         return this._500208440timerComponent;
      }
      
      public function set timerComponent(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._500208440timerComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._500208440timerComponent = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerComponent",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

