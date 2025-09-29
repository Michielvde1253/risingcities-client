package net.bigpoint.cityrama.view.residentialBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.residentialBook.vo.ResidentialNeedVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.ItemRenderer;
   
   public class NeedItemRendered extends ItemRenderer
   {
      private var _1399907075component:NeedItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _needData:*;
      
      private var _dataIsDirty:Boolean;
      
      public function NeedItemRendered()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.autoDrawBackground = false;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               this.mouseChildren = false;
               if(_loc1_ || Boolean(this))
               {
                  this.mouseEnabled = true;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               §§goto(addr79);
            }
         }
         this.mxmlContent = [this._NeedItemRendered_NeedItemComponent1_i()];
         if(_loc1_ || Boolean(this))
         {
            addr79:
            this.addEventListener("creationComplete",this.___NeedItemRendered_ItemRenderer1_creationComplete);
            §§goto(addr84);
         }
         addr84:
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
                  if(_loc3_ && _loc3_)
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
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.data = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(!RandomUtilities.isEqual(param1,this._needData))
               {
                  if(_loc2_)
                  {
                     this._dataIsDirty = true;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            this._needData = param1;
            if(_loc2_ || Boolean(param1))
            {
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ResidentialNeedVo = null;
         if(_loc3_)
         {
            super.commitProperties();
            if(_loc2_ && _loc3_)
            {
            }
            addr36:
            _loc1_ = this._needData as ResidentialNeedVo;
            if(_loc3_)
            {
               if(_loc1_)
               {
                  if(!_loc2_)
                  {
                     §§push(_loc1_.locked);
                     if(!_loc2_)
                     {
                        if(!§§pop())
                        {
                           if(!(_loc2_ && Boolean(_loc1_)))
                           {
                              §§push(_loc1_.available);
                           }
                        }
                        else
                        {
                           §§push(this.component);
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              addr131:
                              §§pop().styleName = "locked";
                              addr130:
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 addr139:
                                 §§push(this.component);
                              }
                           }
                        }
                        §§pop().data = _loc1_;
                        if(!(_loc2_ && Boolean(this)))
                        {
                           this.setTooltips(_loc1_);
                        }
                     }
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§push(this.component);
                           if(!(_loc2_ && Boolean(_loc1_)))
                           {
                              §§push("active");
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§pop().styleName = §§pop();
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           addr105:
                           §§pop().styleName = §§pop();
                           if(_loc2_ && _loc3_)
                           {
                           }
                        }
                        addr113:
                        §§goto(addr139);
                     }
                     else
                     {
                        §§push(this.component);
                        if(!(_loc3_ || _loc2_))
                        {
                           §§goto(addr130);
                        }
                        §§goto(addr131);
                     }
                     if(!_loc2_)
                     {
                        §§goto(addr105);
                     }
                     else
                     {
                        §§goto(addr131);
                     }
                  }
               }
               §§goto(addr153);
            }
            §§goto(addr113);
         }
         if(this._dataIsDirty)
         {
            if(!_loc2_)
            {
               this._dataIsDirty = false;
            }
            §§goto(addr36);
         }
         addr153:
      }
      
      private function setTooltips(param1:ResidentialNeedVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1.locked)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this.toolTip = StringUtil.substitute(ResourceManager.getInstance().getString(String("rcl.tooltips.residentialBook"),String("rcl.tooltips.residentialBook.need.locked")),param1.levelToUnlock);
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            else
            {
               this.toolTip = param1.tooltip;
            }
            §§goto(addr66);
         }
         addr66:
      }
      
      private function _NeedItemRendered_NeedItemComponent1_i() : NeedItemComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:NeedItemComponent = new NeedItemComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "component";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.component = _loc1_;
               if(_loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"component",this.component);
         }
         return _loc1_;
      }
      
      public function ___NeedItemRendered_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get component() : NeedItemComponent
      {
         return this._1399907075component;
      }
      
      public function set component(param1:NeedItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1399907075component;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1399907075component = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"component",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr54);
                  }
               }
            }
         }
      }
   }
}

