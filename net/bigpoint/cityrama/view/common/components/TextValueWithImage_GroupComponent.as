package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class TextValueWithImage_GroupComponent extends HGroup
   {
      private var _1055687225textLabel:LocaLabel;
      
      private var _816216256visual:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function TextValueWithImage_GroupComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         mx_internal::_document = this;
         if(_loc2_ || _loc1_)
         {
            this.gap = 0;
            if(_loc2_)
            {
               §§goto(addr53);
            }
         }
         addr53:
         this.verticalAlign = "middle";
         if(_loc2_)
         {
            this.paddingBottom = 4;
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr75);
         }
         this.mxmlContent = [this._TextValueWithImage_GroupComponent_LocaLabel1_i(),this._TextValueWithImage_GroupComponent_Group1_c()];
         addr75:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
            this.__moduleFactoryInitialized = true;
            addr61:
            return;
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
      
      private function _TextValueWithImage_GroupComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "fontABlack";
            if(!_loc2_)
            {
               _loc1_.text = "+ 1112";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.maxWidth = 55;
                  if(!_loc2_)
                  {
                     _loc1_.minWidth = 55;
                     if(!_loc2_)
                     {
                        _loc1_.setStyle("paddingTop",6);
                        if(_loc2_)
                        {
                        }
                        addr128:
                        BindingManager.executeBindings(this,"textLabel",this.textLabel);
                     }
                     addr91:
                     _loc1_.id = "textLabel";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr128);
                  }
                  §§goto(addr134);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr101:
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr128);
                  }
                  §§goto(addr134);
               }
               this.textLabel = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr128);
               }
               addr134:
               return _loc1_;
            }
            _loc1_.setStyle("color",5726299);
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr101);
         }
         _loc1_.setStyle("textAlign","right");
         if(_loc3_ || _loc2_)
         {
            _loc1_.setStyle("fontSize",13);
            if(_loc2_)
            {
            }
            §§goto(addr101);
         }
         §§goto(addr91);
      }
      
      private function _TextValueWithImage_GroupComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 32;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr60);
         }
         _loc1_.height = 28;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._TextValueWithImage_GroupComponent_BriskImageDynaLib1_i()];
            if(_loc2_)
            {
               §§goto(addr60);
            }
         }
         addr60:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _TextValueWithImage_GroupComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.verticalCenter = 0;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc3_ && Boolean(this)))
            {
               addr61:
               _loc1_.dynaBmpSourceName = "dd_button_icon";
               if(_loc2_ || Boolean(this))
               {
                  addr71:
                  _loc1_.id = "visual";
                  if(_loc3_ && _loc2_)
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
                  }
                  §§goto(addr108);
               }
               §§goto(addr98);
            }
            addr98:
            this.visual = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr108:
               BindingManager.executeBindings(this,"visual",this.visual);
            }
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      [Bindable(event="propertyChange")]
      public function get textLabel() : LocaLabel
      {
         return this._1055687225textLabel;
      }
      
      public function set textLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1055687225textLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1055687225textLabel = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get visual() : BriskImageDynaLib
      {
         return this._816216256visual;
      }
      
      public function set visual(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._816216256visual;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._816216256visual = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visual",_loc2_,param1));
            }
         }
         addr68:
      }
   }
}

