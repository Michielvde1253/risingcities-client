package net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Back;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.common.vo.RewardImprovementItemComponentVo;
   import net.bigpoint.cityrama.view.common.components.RewardItemComponent;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ImprovementStoreAnimationMediator;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.Events.ImprovementStoreItemRendererEvent;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ImprovementStoreRewardItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _3059471comp:RewardItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dataDirty:Boolean;
      
      private var _compdata:RewardImprovementItemComponentVo;
      
      private var _alphaAnim:TweenMax;
      
      private var _scaleAnim:TweenMax;
      
      private var color:uint = 16711935;
      
      public function ImprovementStoreRewardItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.autoDrawBackground = false;
                  if(_loc1_)
                  {
                  }
                  addr53:
                  this.addEventListener("rollOver",this.___ImprovementStoreRewardItemRenderer_ItemRenderer1_rollOver);
                  if(_loc1_ && _loc1_)
                  {
                  }
                  §§goto(addr103);
               }
            }
            this.mxmlContent = [this._ImprovementStoreRewardItemRenderer_HGroup1_c()];
            if(!_loc1_)
            {
               this.currentState = "normal";
               if(_loc1_)
               {
               }
               addr103:
               return;
            }
            §§goto(addr53);
         }
         this.addEventListener("rollOut",this.___ImprovementStoreRewardItemRenderer_ItemRenderer1_rollOut);
         if(!_loc1_)
         {
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"hovered",
               "overrides":[]
            }),new State({
               "name":"selected",
               "overrides":[]
            })];
         }
         §§goto(addr53);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.data = param1;
            if(_loc3_)
            {
               this._compdata = param1 as RewardImprovementItemComponentVo;
               if(!_loc2_)
               {
                  this._dataDirty = true;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr47);
            }
         }
         invalidateProperties();
         addr47:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               §§push(this._dataDirty);
               if(!(_loc3_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        this._dataDirty = false;
                        if(!_loc3_)
                        {
                           §§push(this.comp);
                           if(_loc2_)
                           {
                              §§push(this._compdata);
                              if(_loc2_)
                              {
                                 §§pop().data = §§pop();
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(this._compdata);
                                    if(_loc2_)
                                    {
                                       §§push(§§pop().animationDelay);
                                       if(!_loc3_)
                                       {
                                          §§push(0);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             if(§§pop() >= §§pop())
                                             {
                                                if(_loc3_ && _loc3_)
                                                {
                                                }
                                                §§goto(addr228);
                                             }
                                             else
                                             {
                                                §§push(this._compdata);
                                                if(_loc3_ && _loc3_)
                                                {
                                                }
                                             }
                                             addr182:
                                             addr184:
                                             addr183:
                                             §§push(§§pop().animationDelay == -3);
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                addr192:
                                                §§push(§§pop());
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   addr201:
                                                   if(§§pop())
                                                   {
                                                      if(_loc2_ || _loc2_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(_loc2_ || Boolean(_loc1_))
                                                {
                                                   addr228:
                                                   §§goto(addr276);
                                                }
                                                addr274:
                                                addr276:
                                                addr284:
                                                §§push(this.comp);
                                                if(_loc2_ || _loc2_)
                                                {
                                                   addr237:
                                                   §§push(this._compdata);
                                                }
                                                §§pop().scaleX = this.comp.scaleY = 1;
                                                return;
                                                §§push(this.comp);
                                             }
                                             §§goto(addr228);
                                          }
                                          addr130:
                                          if(§§pop() == §§pop())
                                          {
                                             if(!_loc3_)
                                             {
                                                addr140:
                                                this.stopAlphaTween();
                                                if(_loc2_ || Boolean(this))
                                                {
                                                }
                                                §§push(this.comp);
                                                if(_loc2_)
                                                {
                                                }
                                                §§goto(addr237);
                                             }
                                             §§goto(addr228);
                                          }
                                          addr158:
                                          §§push(this._compdata);
                                          if(_loc2_ || Boolean(_loc1_))
                                          {
                                             §§push(§§pop());
                                             if(!_loc3_)
                                             {
                                                §§push(§§pop());
                                                if(_loc2_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc2_)
                                                      {
                                                         §§pop();
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         §§goto(addr274);
                                                      }
                                                   }
                                                }
                                                §§goto(addr201);
                                             }
                                             §§goto(addr192);
                                          }
                                          §§goto(addr182);
                                       }
                                       addr95:
                                       §§push(-1);
                                       if(_loc2_)
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             if(_loc2_ || _loc3_)
                                             {
                                             }
                                             §§goto(addr140);
                                          }
                                       }
                                       §§goto(addr184);
                                    }
                                    §§push(§§pop().animationDelay);
                                    if(!_loc3_)
                                    {
                                       §§goto(addr95);
                                    }
                                    §§goto(addr183);
                                 }
                                 §§goto(addr182);
                                 §§push(this._compdata);
                              }
                              §§pop().data = §§pop();
                              if(_loc3_ && _loc3_)
                              {
                              }
                              §§goto(addr274);
                           }
                           §§goto(addr182);
                           §§push(§§pop().alpha == 0);
                        }
                        this.stopScaleTween();
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           §§goto(addr158);
                        }
                        §§goto(addr274);
                     }
                     this.spawnItem(this._compdata.animationDelay);
                     if(_loc3_)
                     {
                     }
                  }
                  addr115:
                  §§push(this._compdata);
                  if(_loc2_)
                  {
                     §§push(§§pop().animationDelay);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(-2);
                        if(!_loc3_)
                        {
                           §§goto(addr130);
                        }
                     }
                  }
                  §§goto(addr182);
               }
               §§pop();
               if(_loc2_)
               {
                  §§goto(addr140);
               }
               §§goto(addr228);
            }
            §§push(this.comp);
            if(_loc2_ || _loc3_)
            {
               §§push(1);
               if(!_loc3_)
               {
                  §§pop().alpha = §§pop();
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr274);
                  }
                  §§goto(addr228);
               }
               §§goto(addr284);
            }
            §§goto(addr228);
         }
         this.init();
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr115);
         }
         §§goto(addr228);
      }
      
      private function init() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc1_)
         {
            §§push(this.comp);
            if(!(_loc2_ && _loc3_))
            {
               §§push(0);
               if(_loc3_)
               {
                  §§pop().alpha = §§pop();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr61);
               }
               §§goto(addr60);
            }
            addr52:
            addr60:
            §§pop().scaleX = §§pop();
            addr61:
            return;
            §§push(this.comp.scaleY = 0);
         }
         §§goto(addr52);
         §§push(this.comp);
      }
      
      private function spawnItem(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.init();
            if(!_loc3_)
            {
               this._alphaAnim = TweenMax.to(this.comp,ImprovementStoreAnimationMediator.spawnDuration,{
                  "alpha":1,
                  "delay":param1,
                  "onComplete":this.stopAlphaTween
               });
               if(_loc3_)
               {
               }
            }
            this._scaleAnim = TweenMax.to(this.comp,ImprovementStoreAnimationMediator.spawnDuration,{
               "transformAroundCenter":{"scale":1},
               "delay":param1,
               "onComplete":this.stopScaleTween,
               "onUpdate":this.measure,
               "ease":Back.easeOut
            });
         }
      }
      
      private function stopAlphaTween() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this._compdata.animationDelay = -3;
            if(_loc1_)
            {
            }
            §§goto(addr43);
         }
         this._alphaAnim.kill();
         if(_loc1_ || _loc2_)
         {
            §§goto(addr43);
         }
         addr43:
         this.comp.alpha = 1;
      }
      
      private function stopScaleTween() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this._scaleAnim.kill();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this.comp);
               if(_loc1_)
               {
                  §§push(1);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().scaleX = §§pop();
                     if(_loc2_ && _loc1_)
                     {
                     }
                     §§goto(addr72);
                  }
                  §§goto(addr67);
               }
               addr66:
               addr67:
               §§pop().scaleY = §§pop();
               if(_loc2_)
               {
               }
               addr72:
               return;
               §§push(1);
            }
            §§goto(addr66);
            §§push(this.comp);
         }
         invalidateSize();
         §§goto(addr72);
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            dispatchEvent(new ImprovementStoreItemRendererEvent(ImprovementStoreItemRendererEvent.ITEM_OVER,true,this._compdata.configID,this.itemIndex));
         }
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new ImprovementStoreItemRendererEvent(ImprovementStoreItemRendererEvent.ITEM_OUT));
         }
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.measure();
            addr95:
            if(_loc1_)
            {
               §§push(scaleX > 0);
               if(_loc1_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr56);
               }
               §§pop();
               if(_loc1_)
               {
                  addr56:
                  if(§§pop())
                  {
                     if(_loc1_ || _loc2_)
                     {
                        measuredWidth = 119 / scaleX;
                        if(_loc1_ || Boolean(this))
                        {
                        }
                     }
                  }
                  else
                  {
                     measuredWidth = 119;
                     if(!(_loc2_ && _loc1_))
                     {
                        measuredHeight = 116;
                     }
                  }
                  return;
                  §§push(scaleY > 0);
               }
            }
            §§goto(addr56);
         }
         measuredHeight = 116 / scaleY;
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr95);
         }
         §§goto(addr56);
      }
      
      private function _ImprovementStoreRewardItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.top = 20;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(!_loc2_)
               {
                  _loc1_.width = 119;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.height = 116;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                     addr96:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr99);
         }
         _loc1_.mxmlContent = [this._ImprovementStoreRewardItemRenderer_RewardItemComponent1_i()];
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr96);
               }
            }
         }
         addr99:
         return _loc1_;
      }
      
      private function _ImprovementStoreRewardItemRenderer_RewardItemComponent1_i() : RewardItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RewardItemComponent = new RewardItemComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.showBottomPaper = false;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "comp";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr79);
                  }
                  §§goto(addr68);
               }
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr68:
                  this.comp = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
         }
         BindingManager.executeBindings(this,"comp",this.comp);
         addr79:
         return _loc1_;
      }
      
      public function ___ImprovementStoreRewardItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.mouseOverHandler(param1);
         }
      }
      
      public function ___ImprovementStoreRewardItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.mouseOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get comp() : RewardItemComponent
      {
         return this._3059471comp;
      }
      
      public function set comp(param1:RewardItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3059471comp;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._3059471comp = param1;
                  if(!_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"comp",_loc2_,param1));
         addr62:
      }
   }
}

