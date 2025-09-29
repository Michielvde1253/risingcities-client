package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import spark.components.VGroup;
   
   public class SimpleTextUiInfolayerContent extends AbstractUIInfolayerComponent
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         _skinParts = {
            "backgroundGroup":true,
            "topInformation":true,
            "header":true,
            "headerIcon":true,
            "contentGroup":false
         };
      }
      
      private var _1031434259textfield:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _implementationData:SimpleTextUiInfolayerContentVo;
      
      public function SimpleTextUiInfolayerContent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr51);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && _loc1_))
         {
            addr51:
            this.maxWidth = 230;
            if(_loc2_)
            {
               this.width = 230;
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr104);
            }
            this.minWidth = 230;
            if(!_loc1_)
            {
               addr71:
               this.minHeight = 40;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.maxHeight = 800;
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               §§goto(addr104);
            }
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._SimpleTextUiInfolayerContent_Array1_c);
            addr104:
            return;
         }
         §§goto(addr71);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      override public function set data(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!(param1 is SimpleTextUiInfolayerContentVo))
            {
               throw new ArgumentError("Wrong VBo for this compoent use ImprovementUiInfolayerContentVo " + this);
            }
            if(_loc3_ || Boolean(this))
            {
               this._implementationData = param1 as SimpleTextUiInfolayerContentVo;
               if(!(_loc2_ && _loc2_))
               {
                  super.data = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr70);
            }
         }
         addr70:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(_dirty)
            {
               if(_loc1_ || Boolean(this))
               {
                  this.textfield.text = this._implementationData.data;
                  if(_loc1_ || _loc2_)
                  {
                     if(!isNaN(this._implementationData.width))
                     {
                        if(_loc1_ || _loc1_)
                        {
                           width = this._implementationData.width;
                           if(_loc2_ && _loc1_)
                           {
                           }
                        }
                     }
                  }
               }
               addr87:
               super.headerIcon.briskDynaVo = this._implementationData.headerIconDynaVo;
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr102);
            }
            §§goto(addr100);
         }
         if(this._implementationData.headerIconDynaVo)
         {
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr87);
         }
         addr100:
         super.commitProperties();
         addr102:
      }
      
      private function _SimpleTextUiInfolayerContent_Array1_c() : Array
      {
         return [this._SimpleTextUiInfolayerContent_VGroup1_c()];
      }
      
      private function _SimpleTextUiInfolayerContent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.paddingLeft = 6;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr100:
                  _loc1_.document = this;
               }
               §§goto(addr103);
            }
            addr83:
            _loc1_.mxmlContent = [this._SimpleTextUiInfolayerContent_LocaLabel1_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr103);
            }
            §§goto(addr100);
         }
         _loc1_.paddingRight = 6;
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               §§goto(addr83);
            }
         }
         addr103:
         return _loc1_;
      }
      
      private function _SimpleTextUiInfolayerContent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "infoLabel";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 95;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr77);
         }
         _loc1_.id = "textfield";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  addr77:
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            addr94:
            this.textfield = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               addr104:
               BindingManager.executeBindings(this,"textfield",this.textfield);
            }
            return _loc1_;
         }
         §§goto(addr104);
      }
      
      [Bindable(event="propertyChange")]
      public function get textfield() : LocaLabel
      {
         return this._1031434259textfield;
      }
      
      public function set textfield(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1031434259textfield;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textfield",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._1031434259textfield = param1;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr49);
         }
         addr63:
      }
   }
}

