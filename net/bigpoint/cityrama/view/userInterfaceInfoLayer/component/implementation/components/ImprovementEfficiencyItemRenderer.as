package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementEfficiencyVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ImprovementEfficiencyItemRenderer extends ItemRenderer
   {
      private var _768466421efficiencyLabel:LocaLabel;
      
      private var _759221112efficiencyValue:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementEfficiencyVo;
      
      private var _dirty:Boolean;
      
      public function ImprovementEfficiencyItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr63);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && Boolean(this)))
         {
            this.autoDrawBackground = false;
            if(_loc1_)
            {
            }
            §§goto(addr73);
         }
         addr63:
         this.percentWidth = 100;
         if(_loc2_ || _loc1_)
         {
            addr73:
            this.mxmlContent = [this._ImprovementEfficiencyItemRenderer_HGroup1_c()];
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && Boolean(param1))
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
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!_loc2_)
               {
                  this._dirty = true;
                  if(!(_loc2_ && _loc3_))
                  {
                     this._data = param1 as ImprovementEfficiencyVo;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               addr74:
               super.data = param1;
            }
            invalidateProperties();
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr74);
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:String = null;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§push(this._dirty);
            if(_loc3_ || Boolean(this))
            {
               if(§§pop())
               {
                  addr76:
                  if(!_loc2_)
                  {
                     §§push(this.efficiencyLabel);
                     §§push(LocaUtils);
                     §§push("rcl.guiinfolayer.improvements");
                     §§push("rcl.guiinfolayer.improvements.efficiencies.");
                     if(_loc3_ || _loc2_)
                     {
                        §§push(§§pop() + this._data.tag);
                     }
                     §§pop().text = §§pop().getString(§§pop(),§§pop());
                     if(_loc2_)
                     {
                     }
                     addr165:
                     §§push(this._data.value >= 0);
                     addr130:
                  }
                  §§push(this.efficiencyValue);
                  if(!_loc2_)
                  {
                     addr143:
                     §§push(this._data);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(§§pop().value);
                        if(!_loc2_)
                        {
                           §§push(0);
                           if(_loc3_)
                           {
                              §§goto(addr215);
                           }
                           §§goto(addr145);
                        }
                        addr144:
                        addr145:
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§goto(addr148);
                           }
                           §§goto(addr127);
                        }
                        else
                        {
                           §§push("efficiencyOutputPos");
                           if(!_loc2_)
                           {
                              §§goto(addr157);
                           }
                        }
                        addr215:
                        §§push(§§pop() > §§pop());
                        if(_loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§push("efficiencyOutputPos");
                                 if(_loc3_)
                                 {
                                    addr127:
                                    §§pop().styleName = §§pop();
                                    if(_loc3_)
                                    {
                                       §§goto(addr130);
                                    }
                                    addr199:
                                    §§push(this.efficiencyValue);
                                    §§push(_loc1_ + Math.floor(Math.abs(this._data.value * 100)).toString() + " %");
                                 }
                                 else
                                 {
                                    addr157:
                                    §§pop().styleName = §§pop();
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§goto(addr165);
                                    }
                                 }
                                 addr173:
                                 §§push("+ ");
                                 if(_loc2_ && Boolean(_loc1_))
                                 {
                                 }
                                 addr183:
                                 _loc1_ = §§pop();
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    §§goto(addr199);
                                 }
                                 §§goto(addr220);
                              }
                              else
                              {
                                 addr148:
                                 §§push("efficiencyOutputNeg");
                                 if(_loc3_)
                                 {
                                    §§goto(addr157);
                                    §§push(§§pop());
                                 }
                              }
                           }
                           else
                           {
                              §§push("efficiencyOutputNeg");
                              if(_loc3_ || _loc2_)
                              {
                                 §§goto(addr127);
                                 §§push(§§pop());
                              }
                           }
                        }
                        §§pop().text = §§pop();
                        if(_loc2_)
                        {
                        }
                        addr220:
                        return;
                        §§push(§§pop() > §§pop());
                     }
                     §§goto(addr144);
                     §§push(0);
                  }
                  else
                  {
                     addr140:
                     §§push(this._data);
                  }
                  §§goto(addr143);
                  §§push(§§pop().value);
               }
               super.commitProperties();
               §§goto(addr220);
            }
            addr170:
            if(§§pop())
            {
               if(!_loc2_)
               {
                  §§goto(addr173);
               }
               §§goto(addr127);
            }
            else
            {
               §§push("- ");
            }
            §§goto(addr183);
         }
         §§push(this._data);
         if(_loc3_ || Boolean(_loc1_))
         {
            §§push(§§pop().moreIsGood);
            if(_loc3_ || _loc3_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr76);
                  }
                  §§goto(addr165);
               }
               else
               {
                  §§push(this.efficiencyValue);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr140);
                  }
               }
               §§goto(addr127);
            }
            §§goto(addr170);
         }
         §§goto(addr165);
      }
      
      private function _ImprovementEfficiencyItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.gap = 1;
               if(_loc2_)
               {
               }
               §§goto(addr70);
            }
            _loc1_.mxmlContent = [this._ImprovementEfficiencyItemRenderer_LocaLabel1_i(),this._ImprovementEfficiencyItemRenderer_LocaLabel2_i()];
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr67:
               _loc1_.document = this;
               §§goto(addr70);
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _ImprovementEfficiencyItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
               _loc1_.percentWidth = 66;
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            _loc1_.styleName = "infoLabelLeft";
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.id = "efficiencyLabel";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         this.efficiencyLabel = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            addr79:
            BindingManager.executeBindings(this,"efficiencyLabel",this.efficiencyLabel);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ImprovementEfficiencyItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 37;
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            _loc1_.styleName = "infoLabelRight";
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
         }
         _loc1_.id = "efficiencyValue";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr68);
               }
               addr68:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr73:
                  this.efficiencyValue = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr83:
                     BindingManager.executeBindings(this,"efficiencyValue",this.efficiencyValue);
                  }
               }
               return _loc1_;
            }
            §§goto(addr73);
         }
         §§goto(addr83);
      }
      
      [Bindable(event="propertyChange")]
      public function get efficiencyLabel() : LocaLabel
      {
         return this._768466421efficiencyLabel;
      }
      
      public function set efficiencyLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._768466421efficiencyLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._768466421efficiencyLabel = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"efficiencyLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get efficiencyValue() : LocaLabel
      {
         return this._759221112efficiencyValue;
      }
      
      public function set efficiencyValue(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._759221112efficiencyValue;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._759221112efficiencyValue = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"efficiencyValue",_loc2_,param1));
            }
         }
      }
   }
}

