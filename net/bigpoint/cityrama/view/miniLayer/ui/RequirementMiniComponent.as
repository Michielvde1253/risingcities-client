package net.bigpoint.cityrama.view.miniLayer.ui
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class RequirementMiniComponent extends HGroup
   {
      private var _1229015684amountLabel:LocaLabel;
      
      private var _399321045checkmark:BriskImageDynaLib;
      
      private var _102265gfx:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _canAfford:Boolean;
      
      private var _data:ConfigOutputDTO;
      
      private var _dirty:Boolean;
      
      public function RequirementMiniComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr34);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && _loc1_))
         {
            addr34:
            this.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               addr51:
               this.percentHeight = 100;
               if(!(_loc1_ && _loc1_))
               {
                  this.verticalAlign = "middle";
                  if(_loc2_ || _loc1_)
                  {
                  }
                  addr83:
                  this.mxmlContent = [this._RequirementMiniComponent_BriskImageDynaLib1_i(),this._RequirementMiniComponent_Group1_c(),this._RequirementMiniComponent_LocaLabel1_i(),this._RequirementMiniComponent_Group2_c(),this._RequirementMiniComponent_BriskImageDynaLib2_i()];
               }
               §§goto(addr96);
            }
            this.gap = 0;
            if(_loc2_)
            {
               §§goto(addr83);
            }
            addr96:
            return;
         }
         §§goto(addr51);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr65);
         }
         this.__moduleFactoryInitialized = true;
         addr65:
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
      
      public function setData(param1:ConfigOutputDTO, param2:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(RandomUtilities.isUnEqual(this._data,param1));
            if(_loc4_)
            {
               §§push(§§pop());
               if(_loc4_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(!§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           §§goto(addr91);
                        }
                     }
                  }
                  §§push(§§pop() == §§pop());
                  if(_loc4_)
                  {
                  }
               }
               §§push(!§§pop());
            }
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._dirty = true;
                  if(!_loc3_)
                  {
                     this._data = param1;
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr91);
                     }
                  }
               }
            }
            §§goto(addr91);
         }
         invalidateProperties();
         addr91:
         if(!_loc3_)
         {
            §§push(param2);
            if(_loc4_)
            {
               §§push(this._canAfford);
            }
         }
         this._canAfford = param2;
         if(_loc4_)
         {
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            super.commitProperties();
            if(_loc3_ || Boolean(_loc1_))
            {
               if(this._dirty)
               {
                  if(_loc3_ || _loc2_)
                  {
                     this._dirty = false;
                     if(_loc3_)
                     {
                        this.amountLabel.text = LocaUtils.getThousendSeperatedNumber(Math.abs(this._data.outputAmount));
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr186:
                  §§push(this.checkmark);
                  if(!_loc2_)
                  {
                     addr198:
                     if(!this._canAfford)
                     {
                        §§push("checkmark_gray");
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                  }
                  §§push("checkmark_green");
                  if(_loc3_)
                  {
                  }
                  §§goto(addr198);
                  addr110:
               }
               §§goto(addr199);
            }
            addr70:
            §§push(this.gfx);
            if(!_loc2_)
            {
               §§push("small_");
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop() + this._data.goodConfig.gfxId);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr102);
               }
               §§pop().dynaBmpSourceName = §§pop();
               if(!_loc2_)
               {
                  addr99:
                  §§push(this.gfx);
               }
               §§goto(addr115);
            }
            addr102:
            §§pop().dynaLibName = §§pop();
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr110);
            }
            else
            {
               var _loc1_:* = this._data.resourceConfig.type;
               if(_loc3_ || Boolean(this))
               {
                  addr164:
                  if(ServerResConst.RESOURCE_VIRTUALCURRENCY !== _loc1_)
                  {
                     §§push(1);
                  }
                  switch(§§pop())
                  {
                     case 0:
                        §§push(this.gfx);
                        if(_loc3_)
                        {
                           §§push("cc_icon_medium");
                           if(_loc3_)
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc2_ && _loc2_)
                              {
                              }
                              addr180:
                              §§push(this.gfx);
                           }
                           break;
                        }
                        §§push("gui_popups_paperPopup");
                        break;
                     default:
                        §§goto(addr180);
                  }
                  §§pop().dynaLibName = §§pop();
                  if(!_loc2_)
                  {
                     §§goto(addr186);
                  }
               }
               addr115:
               §§push(0);
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr164);
               addr115:
            }
            addr199:
            return;
            §§push("gui_popups_smallGoodIcons");
         }
         §§push(this._data);
         if(_loc3_)
         {
            if(§§pop().goodConfig)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr70);
               }
               §§goto(addr99);
            }
            else
            {
               §§push(this._data);
            }
            §§goto(addr186);
         }
         if(§§pop().resourceConfig)
         {
            §§goto(addr115);
         }
         §§goto(addr186);
      }
      
      private function _RequirementMiniComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.id = "gfx";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr64:
                     BindingManager.executeBindings(this,"gfx",this.gfx);
                  }
               }
               this.gfx = _loc1_;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr64);
               }
            }
         }
         return _loc1_;
      }
      
      private function _RequirementMiniComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 2;
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _RequirementMiniComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "levelLabel";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "amountLabel";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr69);
               }
            }
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr69);
         }
         addr69:
         this.amountLabel = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            BindingManager.executeBindings(this,"amountLabel",this.amountLabel);
         }
         return _loc1_;
      }
      
      private function _RequirementMiniComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 4;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _RequirementMiniComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_gray";
               if(_loc3_)
               {
                  _loc1_.id = "checkmark";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  this.checkmark = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr75);
         }
         BindingManager.executeBindings(this,"checkmark",this.checkmark);
         addr75:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get amountLabel() : LocaLabel
      {
         return this._1229015684amountLabel;
      }
      
      public function set amountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1229015684amountLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1229015684amountLabel = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get checkmark() : BriskImageDynaLib
      {
         return this._399321045checkmark;
      }
      
      public function set checkmark(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._399321045checkmark;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._399321045checkmark = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkmark",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get gfx() : BriskImageDynaLib
      {
         return this._102265gfx;
      }
      
      public function set gfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._102265gfx;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gfx",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._102265gfx = param1;
         if(!_loc4_)
         {
            §§goto(addr53);
         }
         §§goto(addr64);
      }
   }
}

