package net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.events.ImprovementInventoryItemRendererEvent;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.vo.ImprovementInventoryItemRendererVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ImprovementInventoryItemRenderer extends ItemRenderer implements IStateClient2
   {
      public static const GET_MORE_EVENT:String = "GET_MORE_EVENT";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         GET_MORE_EVENT = "GET_MORE_EVENT";
         if(_loc1_)
         {
         }
         §§goto(addr29);
      }
      
      public static const itemWidth:Number = 82;
      
      addr29:
      
      private var _1973488541_ImprovementInventoryItemRenderer_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _1973488540_ImprovementInventoryItemRenderer_BriskImageDynaLib3:BriskImageDynaLib;
      
      private var _1973488536_ImprovementInventoryItemRenderer_BriskImageDynaLib7:BriskImageDynaLib;
      
      private var _513842358_ImprovementInventoryItemRenderer_Group1:Group;
      
      private var _1233113849amountGroup:Group;
      
      private var _1781598580getMoreGroup:Group;
      
      private var _1785696745getMoreLabel:LocaLabel;
      
      private var _3242771item:BriskImageDynaLib;
      
      private var _1376040855itemAmountLabel:LocaLabel;
      
      private var _1295462561itemBackground:BriskImageDynaLib;
      
      private var _2126455888itemBadge:BriskImageDynaLib;
      
      private var _283910695masterBG:BriskImageDynaLib;
      
      private var _1849499341plusIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementInventoryItemRendererVo;
      
      private var _dirty:Boolean;
      
      private var _currentRenderState:String = "";
      
      public function ImprovementInventoryItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.minHeight = 87;
                  if(_loc1_)
                  {
                  }
                  addr38:
                  this.autoDrawBackground = false;
                  if(!_loc2_)
                  {
                     this.mxmlContent = [this._ImprovementInventoryItemRenderer_BriskImageDynaLib1_i(),this._ImprovementInventoryItemRenderer_Group1_i(),this._ImprovementInventoryItemRenderer_BriskImageDynaLib7_i(),this._ImprovementInventoryItemRenderer_Group3_i()];
                     if(!_loc2_)
                     {
                        this.currentState = "normal";
                        if(_loc1_)
                        {
                        }
                     }
                     states = [new State({
                        "name":"normal",
                        "overrides":[]
                     }),new State({
                        "name":"disabled",
                        "overrides":[]
                     }),new State({
                        "name":"selected",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"masterBG",
                           "name":"dynaBmpSourceName",
                           "value":"item_master_bg_green"
                        }),new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_Group1",
                           "name":"alpha",
                           "value":0.5
                        }),new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_BriskImageDynaLib7",
                           "name":"visible",
                           "value":true
                        })]
                     }),new State({
                        "name":"over",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"masterBG",
                           "name":"dynaBmpSourceName",
                           "value":"item_master_bg_green"
                        }),new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_BriskImageDynaLib7",
                           "name":"dynaBmpSourceName",
                           "value":"abort_over"
                        })]
                     }),new State({
                        "name":"overAndSelected",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"masterBG",
                           "name":"dynaBmpSourceName",
                           "value":"item_master_bg_green"
                        }),new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_Group1",
                           "name":"alpha",
                           "value":0.5
                        }),new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_BriskImageDynaLib7",
                           "name":"dynaBmpSourceName",
                           "value":"abort_over"
                        }),new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_BriskImageDynaLib7",
                           "name":"visible",
                           "value":true
                        })]
                     }),new State({
                        "name":"empty",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_BriskImageDynaLib2",
                           "name":"visible",
                           "value":false
                        }),new SetProperty().initializeFromObject({
                           "target":"_ImprovementInventoryItemRenderer_BriskImageDynaLib3",
                           "name":"visible",
                           "value":false
                        })]
                     })];
                     addr266:
                     return;
                     addr97:
                  }
               }
               this.minWidth = 82;
               if(!_loc2_)
               {
                  §§goto(addr38);
               }
               addr73:
               this.addEventListener("rollOver",this.___ImprovementInventoryItemRenderer_ItemRenderer1_rollOver);
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr97);
            }
            this.addEventListener("rollOut",this.___ImprovementInventoryItemRenderer_ItemRenderer1_rollOut);
            if(_loc1_ || _loc2_)
            {
               §§goto(addr97);
            }
            §§goto(addr266);
         }
         this.addEventListener("creationComplete",this.___ImprovementInventoryItemRenderer_ItemRenderer1_creationComplete);
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr73);
         }
         §§goto(addr266);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.autoDrawBackground = false;
            if(!_loc2_)
            {
               this.width = itemWidth;
               if(_loc3_ || Boolean(this))
               {
                  this.getMoreLabel.text = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.getMore.capital"));
               }
            }
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super.data = param1;
            if(!_loc3_)
            {
               if(!RandomUtilities.isEqual(this._data,param1))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this._dirty = true;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr71);
            }
         }
         this._data = ImprovementInventoryItemRendererVo(param1);
         if(_loc2_ || _loc3_)
         {
            invalidateProperties();
         }
         addr71:
      }
      
      override public function set selected(param1:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            §§push(this._data);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§push(this._data);
                     if(!(_loc4_ && _loc2_))
                     {
                        §§push(§§pop().isGetMore);
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_)
                           {
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 if(!§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§pop();
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr77);
                                    }
                                    addr188:
                                    var _loc2_:* = §§pop();
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       super.selected = param1;
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§push(_loc2_);
                                          if(_loc3_ || param1)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                             §§goto(addr281);
                                          }
                                          §§goto(addr247);
                                       }
                                       addr242:
                                       §§push(this._data.isEmpty);
                                       if(_loc4_)
                                       {
                                       }
                                       §§goto(addr247);
                                    }
                                    §§push(this._data);
                                    if(_loc3_)
                                    {
                                       §§push(§§pop() == null);
                                       if(_loc3_)
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc4_ && param1)
                                             {
                                             }
                                          }
                                          addr247:
                                          if(§§pop())
                                          {
                                             if(_loc3_ || _loc3_)
                                             {
                                                return;
                                             }
                                          }
                                          else
                                          {
                                             addr271:
                                             dispatchEvent(new ImprovementInventoryItemRendererEvent(ImprovementInventoryItemRendererEvent.SELECTION_CHANGED,this._data.cid,true));
                                          }
                                          addr281:
                                          return;
                                       }
                                       §§pop();
                                       if(!(_loc4_ && _loc2_))
                                       {
                                          §§goto(addr242);
                                       }
                                       §§goto(addr271);
                                    }
                                    §§goto(addr242);
                                 }
                                 addr69:
                                 if(§§pop())
                                 {
                                    if(_loc3_ || _loc3_)
                                    {
                                       addr77:
                                       return;
                                    }
                                    addr91:
                                    if(currentState == "over")
                                    {
                                       if(_loc3_)
                                       {
                                          addr96:
                                          this._currentRenderState = "overAndSelected";
                                          if(_loc4_)
                                          {
                                             addr128:
                                          }
                                       }
                                       addr107:
                                    }
                                    else
                                    {
                                       this._currentRenderState = "selected";
                                       if(!_loc4_)
                                       {
                                          §§goto(addr107);
                                       }
                                    }
                                    addr166:
                                    addr146:
                                    §§push(param1);
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(§§pop());
                                       if(!_loc4_)
                                       {
                                          §§push(§§pop());
                                       }
                                    }
                                    §§pop();
                                    §§push(param1);
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(§§pop() == selected);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    §§goto(addr188);
                                 }
                                 addr179:
                                 §§push(!§§pop());
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    addr187:
                                    §§push(§§pop());
                                 }
                                 §§goto(addr188);
                              }
                              if(§§pop())
                              {
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§goto(addr166);
                                 }
                                 §§goto(addr179);
                              }
                              §§goto(addr187);
                           }
                        }
                        addr88:
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr91);
                           }
                           §§goto(addr96);
                        }
                        else if(currentState == "overAndSelected")
                        {
                           if(_loc4_ && _loc2_)
                           {
                           }
                        }
                        else
                        {
                           this._currentRenderState = "normal";
                           if(!(_loc4_ && _loc2_))
                           {
                              §§goto(addr146);
                           }
                        }
                        §§goto(addr91);
                     }
                  }
                  §§push(this._data);
               }
               §§push(param1);
               if(!_loc4_)
               {
                  §§goto(addr88);
               }
               §§goto(addr179);
            }
            §§push(§§pop().isEmpty);
            if(!(_loc4_ && _loc2_))
            {
               §§push(§§pop());
               if(_loc4_)
               {
               }
               §§goto(addr179);
            }
            §§goto(addr69);
         }
         this._currentRenderState = "over";
         if(_loc3_ || param1)
         {
            §§goto(addr128);
         }
         §§goto(addr91);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this._data);
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        addr268:
                        if(§§pop())
                        {
                           if(!(_loc3_ && _loc1_))
                           {
                              addr278:
                              this.itemBackground.briskDynaVo = this._data.itemBackgroundDynaVo;
                              addr276:
                              if(!_loc3_)
                              {
                                 this.item.briskDynaVo = this._data.itemDynaVo;
                                 if(!_loc3_)
                                 {
                                    addr292:
                                    if(this._data.badgeDynaVo)
                                    {
                                       if(_loc2_)
                                       {
                                       }
                                       addr350:
                                       this.itemAmountLabel.text = this._data.amount.toString();
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                 }
                              }
                              addr318:
                              §§push(this.itemBadge);
                              §§push(this.itemBadge);
                              §§push(this._data.badgeDynaVo == null);
                              if(_loc2_)
                              {
                                 §§push(!§§pop());
                              }
                              var _loc1_:*;
                              §§pop().includeInLayout = _loc1_ = §§pop();
                              §§pop().visible = _loc1_;
                              if(_loc2_ || _loc1_)
                              {
                                 §§goto(addr350);
                              }
                           }
                           addr298:
                           §§push(this.itemBadge);
                           if(_loc2_ || _loc2_)
                           {
                              §§pop().briskDynaVo = this._data.badgeDynaVo;
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr318);
                              }
                              §§goto(addr350);
                           }
                           §§goto(addr318);
                        }
                        super.commitProperties();
                     }
                     addr63:
                     if(§§pop())
                     {
                        if(!(_loc3_ && _loc1_))
                        {
                           this._dirty = false;
                           if(_loc2_)
                           {
                              if(!this.selected)
                              {
                                 if(!_loc3_)
                                 {
                                    this._currentRenderState = "normal";
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       this.setCurrentState("normal");
                                       if(_loc3_ && _loc1_)
                                       {
                                       }
                                       §§goto(addr292);
                                    }
                                    §§goto(addr350);
                                 }
                                 §§goto(addr298);
                              }
                              else
                              {
                                 this.selected = false;
                                 if(_loc2_ || Boolean(this))
                                 {
                                    this.selected = true;
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       addr122:
                                       this.masterBG.visible = this.masterBG.includeInLayout = this._data.useMasterBg;
                                       if(_loc2_)
                                       {
                                          this.getMoreGroup.includeInLayout = this.getMoreGroup.visible = this._data.isGetMore;
                                          if(_loc2_ || _loc3_)
                                          {
                                             addr157:
                                             §§push(this.itemBackground);
                                             if(!_loc3_)
                                             {
                                                this.amountGroup.visible = _loc1_ = this.amountGroup.includeInLayout = this.itemBadge.visible = this.itemBadge.includeInLayout = this.item.visible = this.item.includeInLayout = !this._data.isEmpty && !this._data.isGetMore;
                                                §§push(this.itemBackground);
                                                §§push(_loc1_);
                                                if(!_loc3_)
                                                {
                                                   _loc1_ = §§pop();
                                                   §§push(_loc1_);
                                                }
                                                §§pop().includeInLayout = §§pop();
                                                §§pop().visible = _loc1_;
                                                if(_loc2_)
                                                {
                                                   §§push(this._data);
                                                   if(_loc3_ && _loc1_)
                                                   {
                                                   }
                                                   §§goto(addr292);
                                                }
                                                addr255:
                                                §§push(this._data);
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   §§push(§§pop().isGetMore);
                                                   if(_loc2_)
                                                   {
                                                      addr267:
                                                      §§push(!§§pop());
                                                   }
                                                   §§goto(addr268);
                                                }
                                                §§goto(addr292);
                                             }
                                             §§goto(addr278);
                                          }
                                          §§goto(addr298);
                                       }
                                       §§goto(addr292);
                                    }
                                    §§goto(addr276);
                                 }
                              }
                           }
                        }
                        §§goto(addr122);
                     }
                     §§goto(addr268);
                  }
                  addr249:
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(_loc2_)
                        {
                           §§goto(addr255);
                        }
                        §§goto(addr278);
                     }
                     §§goto(addr267);
                  }
                  §§goto(addr268);
               }
               §§pop();
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(this._dirty);
                  if(_loc2_ || _loc1_)
                  {
                     §§push(§§pop());
                     if(!_loc3_)
                     {
                        §§goto(addr63);
                     }
                     addr245:
                     §§push(!§§pop());
                     if(_loc2_)
                     {
                        §§goto(addr249);
                        §§push(§§pop());
                     }
                  }
                  §§goto(addr267);
               }
               §§goto(addr157);
            }
            §§push(§§pop().isEmpty);
            if(_loc2_)
            {
               §§goto(addr245);
            }
            §§goto(addr268);
         }
      }
      
      override protected function getCurrentRendererState() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._currentRenderState);
            if(!_loc1_)
            {
               if(§§pop() != "")
               {
                  if(!_loc1_)
                  {
                     return this._currentRenderState;
                  }
               }
            }
         }
         return super.getCurrentRendererState();
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this._data);
            if(!(_loc3_ && Boolean(this)))
            {
               if(§§pop() != null)
               {
                  addr73:
                  if(!_loc3_)
                  {
                     §§push(this._data);
                  }
                  super.setCurrentState(param1,param2);
               }
               addr63:
               this._currentRenderState = param1;
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr73);
               }
            }
            if(§§pop().isEmpty)
            {
               if(_loc4_ || Boolean(param1))
               {
                  param1 = "normal";
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr73);
            }
            §§goto(addr63);
         }
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(this._data.isEmpty)
            {
               if(!_loc2_)
               {
                  this.setCurrentState("over");
                  addr45:
                  if(_loc2_)
                  {
                     addr63:
                     dispatchEvent(new ImprovementInventoryItemRendererEvent(ImprovementInventoryItemRendererEvent.ITEM_OVER,this._data.cid,true,this._data.improvementVo));
                     addr57:
                  }
               }
            }
            else if(!selected)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr45);
               }
               §§goto(addr57);
            }
            else
            {
               this.setCurrentState("overAndSelected");
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
            }
            return;
         }
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this._data.isEmpty)
            {
               if(_loc3_)
               {
                  return;
               }
               addr74:
               dispatchEvent(new ImprovementInventoryItemRendererEvent(ImprovementInventoryItemRendererEvent.ITEM_OUT));
            }
            else if(!selected)
            {
               if(_loc2_ && _loc3_)
               {
               }
               addr63:
               §§goto(addr74);
            }
            else
            {
               this.setCurrentState("selected");
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr74);
               }
            }
            return;
         }
         this.setCurrentState("normal");
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr63);
         }
         §§goto(addr74);
      }
      
      private function handleGetMore() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            dispatchEvent(new Event(GET_MORE_EVENT,true));
         }
      }
      
      public function get isEmpty() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._data);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this._data);
                  }
               }
            }
            §§push(§§pop().isEmpty);
            if(_loc2_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(!_loc1_)
                  {
                     §§push(false);
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr53);
               }
            }
            return §§pop();
         }
         addr53:
         true;
         return §§pop();
      }
      
      override public function get measuredWidth() : Number
      {
         return itemWidth;
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "item_master_bg_normal";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.top = 5;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.id = "masterBG";
                        if(_loc2_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr110);
                     }
                     §§goto(addr94);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr94:
               this.masterBG = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr110);
         }
         BindingManager.executeBindings(this,"masterBG",this.masterBG);
         addr110:
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.alpha = 1;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.mxmlContent = [this._ImprovementInventoryItemRenderer_Group2_i(),this._ImprovementInventoryItemRenderer_BriskImageDynaLib4_i(),this._ImprovementInventoryItemRenderer_VGroup1_c(),this._ImprovementInventoryItemRenderer_BriskImageDynaLib6_i()];
                     if(_loc3_)
                     {
                        _loc1_.id = "_ImprovementInventoryItemRenderer_Group1";
                        if(_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr97:
                        this._ImprovementInventoryItemRenderer_Group1 = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr97);
                  }
               }
            }
            BindingManager.executeBindings(this,"_ImprovementInventoryItemRenderer_Group1",this._ImprovementInventoryItemRenderer_Group1);
         }
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 22;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.top = 68;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._ImprovementInventoryItemRenderer_BriskImageDynaLib2_i(),this._ImprovementInventoryItemRenderer_HGroup1_c()];
               if(_loc3_)
               {
                  _loc1_.id = "amountGroup";
                  if(_loc3_)
                  {
                  }
                  addr108:
                  BindingManager.executeBindings(this,"amountGroup",this.amountGroup);
               }
            }
            §§goto(addr114);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr114);
            }
            §§goto(addr108);
         }
         this.amountGroup = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr108);
         }
         addr114:
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 22;
            if(!_loc2_)
            {
               _loc1_.width = 61;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.dynaLibName = "gui_ui_inventory";
                     if(_loc3_)
                     {
                        _loc1_.dynaBmpSourceName = "item_amount_bg";
                        if(_loc3_)
                        {
                        }
                        addr79:
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                           §§goto(addr100);
                        }
                        this._ImprovementInventoryItemRenderer_BriskImageDynaLib2 = _loc1_;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr100);
                     }
                  }
                  §§goto(addr94);
               }
            }
            _loc1_.id = "_ImprovementInventoryItemRenderer_BriskImageDynaLib2";
            if(_loc3_)
            {
               §§goto(addr79);
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         addr94:
         BindingManager.executeBindings(this,"_ImprovementInventoryItemRenderer_BriskImageDynaLib2",this._ImprovementInventoryItemRenderer_BriskImageDynaLib2);
         addr100:
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.top = 4;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr63);
            }
            §§goto(addr58);
         }
         _loc1_.mxmlContent = [this._ImprovementInventoryItemRenderer_BriskImageDynaLib3_i(),this._ImprovementInventoryItemRenderer_LocaLabel1_i()];
         if(!_loc2_)
         {
            addr58:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr63);
               }
            }
            §§goto(addr63);
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.height = 14;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 15;
               if(_loc3_ && _loc2_)
               {
               }
               addr83:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr88:
                  this._ImprovementInventoryItemRenderer_BriskImageDynaLib3 = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr98:
                     BindingManager.executeBindings(this,"_ImprovementInventoryItemRenderer_BriskImageDynaLib3",this._ImprovementInventoryItemRenderer_BriskImageDynaLib3);
                  }
               }
               §§goto(addr104);
            }
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "amount_icon_mini";
               if(_loc2_)
               {
               }
               addr104:
               return _loc1_;
            }
            §§goto(addr88);
         }
         _loc1_.id = "_ImprovementInventoryItemRenderer_BriskImageDynaLib3";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr88);
         }
         §§goto(addr98);
      }
      
      private function _ImprovementInventoryItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "improvementAmount";
            if(_loc2_)
            {
               _loc1_.setStyle("paddingTop",3);
               if(_loc2_)
               {
                  _loc1_.id = "itemAmountLabel";
                  if(!_loc3_)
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
                  }
               }
               this.itemAmountLabel = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"itemAmountLabel",this.itemAmountLabel);
         }
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.top = 9;
            if(_loc3_)
            {
            }
            addr79:
            BindingManager.executeBindings(this,"itemBackground",this.itemBackground);
            §§goto(addr85);
         }
         _loc1_.id = "itemBackground";
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            this.itemBackground = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ImprovementInventoryItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 64;
            if(_loc3_ || _loc3_)
            {
               _loc1_.height = 63;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_)
                     {
                        _loc1_.paddingLeft = 10;
                        if(_loc2_)
                        {
                        }
                     }
                     addr91:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr96:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._ImprovementInventoryItemRenderer_BriskImageDynaLib5_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr91);
            }
            §§goto(addr96);
         }
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.maxWidth = 64;
            if(_loc2_ || _loc2_)
            {
            }
            addr83:
            this.item = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               addr93:
               BindingManager.executeBindings(this,"item",this.item);
            }
            §§goto(addr99);
         }
         _loc1_.maxHeight = 63;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "item";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr99:
                     return _loc1_;
                  }
               }
            }
            §§goto(addr93);
         }
         §§goto(addr83);
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.top = 9;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.left = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "itemBadge";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr80);
               }
               §§goto(addr69);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr69:
               this.itemBadge = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"itemBadge",this.itemBadge);
         addr80:
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.height = 25;
            if(_loc3_)
            {
               _loc1_.width = 25;
               if(_loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.dynaBmpSourceName = "abort_normal";
                     if(_loc3_)
                     {
                        _loc1_.visible = false;
                        if(_loc3_)
                        {
                        }
                        addr72:
                        _loc1_.id = "_ImprovementInventoryItemRenderer_BriskImageDynaLib7";
                        if(_loc2_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr89:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               this._ImprovementInventoryItemRenderer_BriskImageDynaLib7 = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr105);
            }
            BindingManager.executeBindings(this,"_ImprovementInventoryItemRenderer_BriskImageDynaLib7",this._ImprovementInventoryItemRenderer_BriskImageDynaLib7);
            §§goto(addr105);
         }
         _loc1_.right = 0;
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr72);
            }
            §§goto(addr89);
         }
         addr105:
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
               _loc1_.visible = false;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovementInventoryItemRenderer_BriskImageDynaLib8_c(),this._ImprovementInventoryItemRenderer_HGroup2_c(),this._ImprovementInventoryItemRenderer_BriskImageDynaLib9_i()];
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("mouseOver",this.__getMoreGroup_mouseOver);
                     if(_loc3_)
                     {
                        _loc1_.addEventListener("mouseOut",this.__getMoreGroup_mouseOut);
                        if(_loc3_)
                        {
                           _loc1_.addEventListener("click",this.__getMoreGroup_click);
                           if(!(_loc2_ && _loc3_))
                           {
                              _loc1_.id = "getMoreGroup";
                              if(_loc2_ && _loc3_)
                              {
                              }
                           }
                           if(!_loc1_.document)
                           {
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                        }
                     }
                     addr121:
                     BindingManager.executeBindings(this,"getMoreGroup",this.getMoreGroup);
                  }
                  §§goto(addr127);
               }
            }
            §§goto(addr111);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr111:
            this.getMoreGroup = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr121);
            }
            addr127:
            return _loc1_;
         }
         §§goto(addr121);
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "postit_get_more";
               if(_loc3_)
               {
                  _loc1_.left = 9;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.top = 6;
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 44;
            if(_loc3_)
            {
               _loc1_.width = 52;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr109);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = 27;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.left = 14;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.mxmlContent = [this._ImprovementInventoryItemRenderer_LocaLabel2_i()];
                     if(_loc3_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         addr109:
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "whiteNineCenter";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc2_)
               {
               }
               §§goto(addr105);
            }
            _loc1_.percentWidth = 97;
            if(_loc3_ || _loc3_)
            {
               _loc1_.id = "getMoreLabel";
               if(_loc2_ && _loc3_)
               {
               }
               addr99:
               BindingManager.executeBindings(this,"getMoreLabel",this.getMoreLabel);
               §§goto(addr105);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr105);
         }
         this.getMoreLabel = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr99);
         }
         addr105:
         return _loc1_;
      }
      
      private function _ImprovementInventoryItemRenderer_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.right = -5;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr88:
               this.plusIcon = _loc1_;
               if(_loc2_ || _loc3_)
               {
                  addr98:
                  BindingManager.executeBindings(this,"plusIcon",this.plusIcon);
               }
            }
            §§goto(addr104);
         }
         _loc1_.id = "plusIcon";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr104:
                  return _loc1_;
               }
            }
            §§goto(addr88);
         }
         §§goto(addr98);
      }
      
      public function __getMoreGroup_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.plusIcon);
            if(!_loc3_)
            {
               addr45:
               §§push(this.plusIcon);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().scaleX = §§pop().scaleX + 0.05;
                  if(_loc2_)
                  {
                     §§push(this.plusIcon);
                  }
               }
               §§pop().scaleY = §§pop().scaleY + 0.05;
            }
            §§goto(addr45);
            §§push(this.plusIcon);
         }
      }
      
      public function __getMoreGroup_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this.plusIcon);
            if(!_loc2_)
            {
               addr41:
               §§push(1);
               if(!_loc2_)
               {
                  §§pop().scaleX = §§pop();
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     §§push(this.plusIcon);
                  }
               }
               §§pop().scaleY = §§pop();
            }
            §§goto(addr41);
            §§push(1);
         }
      }
      
      public function __getMoreGroup_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleGetMore();
         }
      }
      
      public function ___ImprovementInventoryItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___ImprovementInventoryItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.mouseOverHandler(param1);
         }
      }
      
      public function ___ImprovementInventoryItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.mouseOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementInventoryItemRenderer_BriskImageDynaLib2() : BriskImageDynaLib
      {
         return this._1973488541_ImprovementInventoryItemRenderer_BriskImageDynaLib2;
      }
      
      public function set _ImprovementInventoryItemRenderer_BriskImageDynaLib2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1973488541_ImprovementInventoryItemRenderer_BriskImageDynaLib2;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1973488541_ImprovementInventoryItemRenderer_BriskImageDynaLib2 = param1;
                  if(_loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementInventoryItemRenderer_BriskImageDynaLib2",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementInventoryItemRenderer_BriskImageDynaLib3() : BriskImageDynaLib
      {
         return this._1973488540_ImprovementInventoryItemRenderer_BriskImageDynaLib3;
      }
      
      public function set _ImprovementInventoryItemRenderer_BriskImageDynaLib3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1973488540_ImprovementInventoryItemRenderer_BriskImageDynaLib3;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1973488540_ImprovementInventoryItemRenderer_BriskImageDynaLib3 = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementInventoryItemRenderer_BriskImageDynaLib3",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementInventoryItemRenderer_BriskImageDynaLib7() : BriskImageDynaLib
      {
         return this._1973488536_ImprovementInventoryItemRenderer_BriskImageDynaLib7;
      }
      
      public function set _ImprovementInventoryItemRenderer_BriskImageDynaLib7(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1973488536_ImprovementInventoryItemRenderer_BriskImageDynaLib7;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         this._1973488536_ImprovementInventoryItemRenderer_BriskImageDynaLib7 = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementInventoryItemRenderer_BriskImageDynaLib7",_loc2_,param1));
               }
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementInventoryItemRenderer_Group1() : Group
      {
         return this._513842358_ImprovementInventoryItemRenderer_Group1;
      }
      
      public function set _ImprovementInventoryItemRenderer_Group1(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._513842358_ImprovementInventoryItemRenderer_Group1;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._513842358_ImprovementInventoryItemRenderer_Group1 = param1;
                  if(_loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementInventoryItemRenderer_Group1",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get amountGroup() : Group
      {
         return this._1233113849amountGroup;
      }
      
      public function set amountGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1233113849amountGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1233113849amountGroup = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get getMoreGroup() : Group
      {
         return this._1781598580getMoreGroup;
      }
      
      public function set getMoreGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1781598580getMoreGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr37:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr43:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"getMoreGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1781598580getMoreGroup = param1;
         if(_loc4_)
         {
            §§goto(addr37);
         }
         §§goto(addr43);
      }
      
      [Bindable(event="propertyChange")]
      public function get getMoreLabel() : LocaLabel
      {
         return this._1785696745getMoreLabel;
      }
      
      public function set getMoreLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1785696745getMoreLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1785696745getMoreLabel = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"getMoreLabel",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get item() : BriskImageDynaLib
      {
         return this._3242771item;
      }
      
      public function set item(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3242771item;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this._3242771item = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"item",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemAmountLabel() : LocaLabel
      {
         return this._1376040855itemAmountLabel;
      }
      
      public function set itemAmountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1376040855itemAmountLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1376040855itemAmountLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmountLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemBackground() : BriskImageDynaLib
      {
         return this._1295462561itemBackground;
      }
      
      public function set itemBackground(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1295462561itemBackground;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1295462561itemBackground = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemBackground",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemBadge() : BriskImageDynaLib
      {
         return this._2126455888itemBadge;
      }
      
      public function set itemBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2126455888itemBadge;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr72);
         }
         this._2126455888itemBadge = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemBadge",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get masterBG() : BriskImageDynaLib
      {
         return this._283910695masterBG;
      }
      
      public function set masterBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._283910695masterBG;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masterBG",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._283910695masterBG = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get plusIcon() : BriskImageDynaLib
      {
         return this._1849499341plusIcon;
      }
      
      public function set plusIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1849499341plusIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1849499341plusIcon = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusIcon",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

