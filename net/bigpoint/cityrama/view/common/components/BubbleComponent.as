package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class BubbleComponent extends Group
   {
      private var _809612678contentGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function BubbleComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr67);
         }
         mx_internal::_document = this;
         if(_loc1_ || _loc1_)
         {
            this.percentWidth = 100;
            if(_loc1_ || _loc1_)
            {
               this.percentHeight = 100;
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr67);
               }
            }
         }
         addr67:
         this.mxmlContent = [this._BubbleComponent_HGroup1_c(),this._BubbleComponent_Group2_i()];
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
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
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
      
      private function _BubbleComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr94);
            }
            _loc1_.gap = 0;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.mxmlContent = [this._BubbleComponent_VGroup1_c(),this._BubbleComponent_VGroup2_c(),this._BubbleComponent_VGroup3_c()];
         if(!(_loc3_ && _loc2_))
         {
            addr84:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr94);
               }
            }
            §§goto(addr94);
         }
         addr94:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BubbleComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "right";
                  if(_loc2_)
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr86);
               }
               _loc1_.document = this;
               addr86:
               return _loc1_;
            }
         }
         _loc1_.mxmlContent = [this._BubbleComponent_BriskImageDynaLib1_c(),this._BubbleComponent_BriskImageDynaLib2_c(),this._BubbleComponent_BriskImageDynaLib3_c(),this._BubbleComponent_BriskImageDynaLib4_c(),this._BubbleComponent_BriskImageDynaLib5_c()];
         if(_loc3_ && _loc2_)
         {
         }
         §§goto(addr78);
      }
      
      private function _BubbleComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_tl";
            if(_loc2_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaLibName = "gui_ui_questSide";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_l";
            if(_loc2_)
            {
            }
            addr64:
            _loc1_.document = this;
            §§goto(addr67);
         }
         _loc1_.dynaLibName = "gui_ui_questSide";
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr67:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         §§goto(addr64);
      }
      
      private function _BubbleComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_cone";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr64);
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr61:
               _loc1_.document = this;
               §§goto(addr64);
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_l";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_bl";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr62);
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _BubbleComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr69:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.mxmlContent = [this._BubbleComponent_BriskImageDynaLib6_c(),this._BubbleComponent_BriskImageDynaLib7_c(),this._BubbleComponent_BriskImageDynaLib8_c()];
            if(_loc2_ || _loc3_)
            {
               §§goto(addr69);
            }
         }
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_t";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr76);
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr73:
               _loc1_.document = this;
               §§goto(addr76);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_c";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_b";
            if(_loc2_ && _loc3_)
            {
            }
            _loc1_.percentWidth = 100;
            §§goto(addr42);
         }
         _loc1_.dynaLibName = "gui_ui_questSide";
         if(!_loc2_)
         {
            addr42:
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr72);
            }
            _loc1_.document = this;
            §§goto(addr72);
         }
         addr72:
         return _loc1_;
      }
      
      private function _BubbleComponent_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr74);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._BubbleComponent_BriskImageDynaLib9_c(),this._BubbleComponent_BriskImageDynaLib10_c(),this._BubbleComponent_BriskImageDynaLib11_c()];
            if(!(_loc3_ && _loc3_))
            {
               addr74:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr79:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr79);
      }
      
      private function _BubbleComponent_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_tr";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_)
               {
               }
               §§goto(addr59);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr59);
            }
         }
         addr59:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_r";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _BubbleComponent_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_br";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _BubbleComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr64);
            }
            addr52:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr64:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr69:
                     this.contentGroup = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr85);
                  }
                  BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
                  §§goto(addr85);
               }
               addr85:
               return _loc1_;
            }
            §§goto(addr69);
         }
         _loc1_.id = "contentGroup";
         if(_loc3_ || _loc2_)
         {
            §§goto(addr52);
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._809612678contentGroup = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
            }
         }
      }
   }
}

