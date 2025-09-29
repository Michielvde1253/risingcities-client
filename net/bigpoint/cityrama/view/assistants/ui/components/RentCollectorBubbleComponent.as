package net.bigpoint.cityrama.view.assistants.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class RentCollectorBubbleComponent extends Group
   {
      private var _809612678contentGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function RentCollectorBubbleComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.percentWidth = 100;
                  if(!_loc1_)
                  {
                     this.percentHeight = 100;
                     if(_loc1_)
                     {
                     }
                  }
                  this.rotation = 180;
                  if(_loc2_ || _loc1_)
                  {
                     this.mxmlContent = [this._RentCollectorBubbleComponent_HGroup1_c(),this._RentCollectorBubbleComponent_Group2_i()];
                  }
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
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     return;
                  }
               }
            }
            §§goto(addr49);
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function _RentCollectorBubbleComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
         }
         _loc1_.gap = 0;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._RentCollectorBubbleComponent_VGroup1_c(),this._RentCollectorBubbleComponent_VGroup2_c(),this._RentCollectorBubbleComponent_VGroup3_c()];
            if(_loc2_)
            {
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalAlign = "right";
                  if(_loc2_)
                  {
                  }
                  addr84:
                  _loc1_.document = this;
                  §§goto(addr87);
               }
            }
            _loc1_.mxmlContent = [this._RentCollectorBubbleComponent_BriskImageDynaLib1_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib2_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib3_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib4_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib5_c()];
            if(_loc3_)
            {
            }
            addr87:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr84);
            }
         }
         §§goto(addr84);
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_tl";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_l";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_cone";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_)
               {
               }
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr61);
            }
         }
         addr61:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_l";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.height = 15;
                  if(_loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_bl";
            if(_loc3_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.dynaLibName = "gui_ui_questSide";
         if(!_loc2_)
         {
            addr37:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr47:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr47);
      }
      
      private function _RentCollectorBubbleComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr75:
                  _loc1_.document = this;
               }
               _loc1_.mxmlContent = [this._RentCollectorBubbleComponent_BriskImageDynaLib6_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib7_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib8_c()];
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr75);
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_t";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_)
               {
               }
               addr54:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr59:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               §§goto(addr54);
            }
            §§goto(addr59);
         }
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_c";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr76);
            }
            §§goto(addr58);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            addr58:
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            §§goto(addr76);
         }
         addr76:
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_b";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_ || Boolean(this))
               {
               }
               addr73:
               _loc1_.document = this;
               §§goto(addr76);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr76:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr73);
            }
         }
         §§goto(addr73);
      }
      
      private function _RentCollectorBubbleComponent_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._RentCollectorBubbleComponent_BriskImageDynaLib9_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib10_c(),this._RentCollectorBubbleComponent_BriskImageDynaLib11_c()];
            if(_loc2_)
            {
            }
            §§goto(addr65);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr65:
               _loc1_.document = this;
               §§goto(addr68);
            }
         }
         addr68:
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_tr";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr58:
               _loc1_.document = this;
               §§goto(addr61);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_r";
            if(_loc3_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.dynaLibName = "gui_ui_questSide";
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _RentCollectorBubbleComponent_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_infolayer_br";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_ || Boolean(this))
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
      
      private function _RentCollectorBubbleComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "contentGroup";
                  if(_loc3_)
                  {
                  }
                  addr74:
                  BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
                  §§goto(addr80);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr80:
                     return _loc1_;
                  }
                  §§goto(addr74);
               }
            }
         }
         this.contentGroup = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr74);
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._809612678contentGroup = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr68:
      }
   }
}

