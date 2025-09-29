package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.view.citysquare.ui.vo.EventSelectionVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class CitySquareEventSelectionItemRenderer extends ItemRenderer implements IStateClient2
   {
      public static const ITEM_CLICKED:String = "ITEMCLICKED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || CitySquareEventSelectionItemRenderer)
      {
         ITEM_CLICKED = "ITEMCLICKED";
      }
      
      private var _396715431availabilityLabel:LocaLabel;
      
      private var _15876775blueBar:BlueBarComponent;
      
      private var _221873225bottomPostitGroup:Group;
      
      private var _669363565eventHeaderLabel:LocaLabel;
      
      private var _31082035eventIcon:BriskImageDynaLib;
      
      private var _963827425eventImage:BriskImageDynaLib;
      
      private var _1161933810headerGroup:Group;
      
      private var _924938225lockedGfx:BriskImageDynaLib;
      
      private var _1950311277mainPartGroup:Group;
      
      private var _2085991647polaroidframe:BriskImageDynaLib;
      
      private var _1131509414progressBar:ProgressBarComponent;
      
      private var _1574849497timerBarIcon:BriskImageDynaLib;
      
      private var _1639236154timerGroup:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dirty:Boolean;
      
      private var _data:EventSelectionVo;
      
      public function CitySquareEventSelectionItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
                  this.minWidth = 205;
                  if(_loc2_ || _loc1_)
                  {
                     this.width = 205;
                     if(!_loc1_)
                     {
                        this.autoDrawBackground = false;
                        if(!_loc1_)
                        {
                           this.mxmlContent = [this._CitySquareEventSelectionItemRenderer_VGroup1_c()];
                           if(_loc2_ || _loc2_)
                           {
                           }
                           states = [new State({
                              "name":"normal",
                              "overrides":[]
                           }),new State({
                              "name":"hovered",
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"bottomPostitGroup",
                                 "name":"top",
                                 "value":242
                              }),new SetProperty().initializeFromObject({
                                 "target":"mainPartGroup",
                                 "name":"top",
                                 "value":32
                              })]
                           })];
                           addr117:
                        }
                        addr93:
                        this.addEventListener("removedFromStage",this.___CitySquareEventSelectionItemRenderer_ItemRenderer1_removedFromStage);
                        if(_loc1_ && _loc2_)
                        {
                        }
                        §§goto(addr117);
                     }
                     §§goto(addr161);
                  }
               }
            }
            §§goto(addr105);
         }
         this.currentState = "normal";
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr93);
         }
         addr105:
         this.addEventListener("click",this.___CitySquareEventSelectionItemRenderer_ItemRenderer1_click);
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr117);
         }
         addr161:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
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
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(param1 is EventSelectionVo);
            if(_loc3_)
            {
               §§goto(addr85);
            }
            if(!§§pop())
            {
               if(_loc3_ || _loc2_)
               {
                  super.data = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr76:
               this._data = param1 as EventSelectionVo;
               if(!_loc2_)
               {
                  addr83:
                  invalidateProperties();
               }
            }
            addr85:
            if(§§pop())
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§push(RandomUtilities.isEqual(param1,this._data));
               }
            }
            return;
         }
         this._dirty = true;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr76);
         }
         §§goto(addr83);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._data);
            if(_loc3_)
            {
               §§push(§§pop() == null);
               if(_loc3_ || _loc1_)
               {
                  §§push(!§§pop());
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(_loc3_)
                           {
                              §§push(this._dirty);
                              if(_loc2_)
                              {
                              }
                           }
                           addr161:
                           this.lockedGfx.includeInLayout = this.lockedGfx.visible = false;
                           var _loc1_:* = this._data.state;
                           if(_loc3_)
                           {
                              §§push(EventSelectionVo.STATE_RUNNING);
                              if(!_loc2_)
                              {
                                 §§push(_loc1_);
                                 if(!(_loc2_ && Boolean(_loc1_)))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc3_ || Boolean(_loc1_))
                                       {
                                          §§push(0);
                                          if(!(_loc3_ || Boolean(_loc1_)))
                                          {
                                             addr1059:
                                          }
                                       }
                                       addr1064:
                                       switch(§§pop())
                                       {
                                          case 0:
                                             §§push(this.eventHeaderLabel);
                                             if(!_loc2_)
                                             {
                                                §§push(LocaUtils);
                                                §§push("rcl.citysquarequests.");
                                                if(!(_loc2_ && Boolean(_loc1_)))
                                                {
                                                   §§push(§§pop() + this._data.localePackId);
                                                }
                                                §§push("rcl.citysquarequests.");
                                                if(!_loc2_)
                                                {
                                                   §§push(§§pop() + this._data.localePackId);
                                                   if(_loc2_ && Boolean(_loc1_))
                                                   {
                                                   }
                                                   addr207:
                                                   §§push(§§pop().getString(§§pop(),§§pop()));
                                                   if(_loc3_)
                                                   {
                                                      §§pop().text = §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         §§push(this.eventIcon);
                                                         if(_loc3_)
                                                         {
                                                            §§push("quest_bubble_icon_trophy");
                                                            if(!_loc2_)
                                                            {
                                                               §§pop().dynaBmpSourceName = §§pop();
                                                               if(!_loc2_)
                                                               {
                                                                  §§push(this.eventIcon);
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§push("gui_ui_questSide");
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§pop().dynaLibName = §§pop();
                                                                        if(!_loc2_)
                                                                        {
                                                                           §§push(this.timerBarIcon);
                                                                           if(_loc3_ || Boolean(this))
                                                                           {
                                                                              addr395:
                                                                              §§push("gui_popup_citysquare_general");
                                                                              if(!(_loc2_ && Boolean(_loc1_)))
                                                                              {
                                                                                 §§pop().dynaLibName = §§pop();
                                                                                 if(_loc3_ || _loc3_)
                                                                                 {
                                                                                    §§push(this.timerBarIcon);
                                                                                    if(_loc3_)
                                                                                    {
                                                                                       addr876:
                                                                                       §§push("trophy_small");
                                                                                       if(_loc3_ || Boolean(this))
                                                                                       {
                                                                                          §§pop().dynaBmpSourceName = §§pop();
                                                                                          if(!(_loc2_ && Boolean(this)))
                                                                                          {
                                                                                             §§push(this.availabilityLabel);
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                §§push(LocaUtils.getString("rcl.citysquare.questselection","rcl.citysquare.questselection.state.running"));
                                                                                                if(!(_loc2_ && Boolean(this)))
                                                                                                {
                                                                                                   §§pop().text = §§pop();
                                                                                                   if(_loc2_ && _loc3_)
                                                                                                   {
                                                                                                   }
                                                                                                   §§goto(addr1070);
                                                                                                }
                                                                                                addr539:
                                                                                                §§pop().text = §§pop();
                                                                                                if(_loc3_ || _loc2_)
                                                                                                {
                                                                                                   §§push(this.availabilityLabel);
                                                                                                   if(_loc2_ && _loc2_)
                                                                                                   {
                                                                                                   }
                                                                                                   addr895:
                                                                                                   §§pop().maxDisplayedLines = 4;
                                                                                                   addr894:
                                                                                                   if(_loc2_ && _loc3_)
                                                                                                   {
                                                                                                   }
                                                                                                   this.lockedGfx.includeInLayout = this.lockedGfx.visible = true;
                                                                                                   if(_loc3_)
                                                                                                   {
                                                                                                      addr934:
                                                                                                      this.mouseEnabled = this.mouseChildren = false;
                                                                                                      if(_loc3_)
                                                                                                      {
                                                                                                         addr945:
                                                                                                      }
                                                                                                      addr1068:
                                                                                                      super.commitProperties();
                                                                                                   }
                                                                                                   §§goto(addr1070);
                                                                                                }
                                                                                             }
                                                                                             §§push(1);
                                                                                             if(_loc3_ || _loc3_)
                                                                                             {
                                                                                                §§pop().maxDisplayedLines = §§pop();
                                                                                                if(_loc3_ || Boolean(this))
                                                                                                {
                                                                                                   addr572:
                                                                                                   this.setTimer();
                                                                                                   TweenMax.delayedCall(1,this.updateTimer);
                                                                                                   if(_loc3_)
                                                                                                   {
                                                                                                      addr585:
                                                                                                      this.progressBar.barColours = ProgressBarComponent.BLUE_BAR;
                                                                                                      addr583:
                                                                                                      addr581:
                                                                                                      if(_loc3_ || _loc1_)
                                                                                                      {
                                                                                                         this.timerGroup.visible = _loc1_ = true;
                                                                                                         this.timerGroup.includeInLayout = _loc1_;
                                                                                                         if(!_loc2_)
                                                                                                         {
                                                                                                            addr606:
                                                                                                         }
                                                                                                         §§goto(addr1068);
                                                                                                      }
                                                                                                      addr718:
                                                                                                      §§push(this.availabilityLabel);
                                                                                                      if(!_loc2_)
                                                                                                      {
                                                                                                         addr722:
                                                                                                         §§push(this.upcomingText);
                                                                                                         if(!(_loc2_ && _loc3_))
                                                                                                         {
                                                                                                            addr731:
                                                                                                            §§pop().text = §§pop();
                                                                                                            if(_loc3_ || _loc1_)
                                                                                                            {
                                                                                                               §§push(this.availabilityLabel);
                                                                                                               if(_loc3_ || Boolean(this))
                                                                                                               {
                                                                                                                  addr748:
                                                                                                                  §§push(4);
                                                                                                                  if(_loc3_ || _loc1_)
                                                                                                                  {
                                                                                                                     addr756:
                                                                                                                     §§pop().maxDisplayedLines = §§pop();
                                                                                                                     if(_loc2_)
                                                                                                                     {
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr945);
                                                                                                         }
                                                                                                         addr889:
                                                                                                         §§pop().text = §§pop();
                                                                                                         if(_loc2_)
                                                                                                         {
                                                                                                         }
                                                                                                         §§goto(addr934);
                                                                                                      }
                                                                                                      addr885:
                                                                                                      §§goto(addr889);
                                                                                                      §§push(LocaUtils.getString("rcl.citysquare.questselection","rcl.citysquare.questselection.state.empty"));
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   addr631:
                                                                                                   §§push(this.eventIcon);
                                                                                                   if(_loc2_)
                                                                                                   {
                                                                                                   }
                                                                                                   §§pop().dynaBmpSourceName = "architect_icon_blocked";
                                                                                                   if(_loc3_ || _loc3_)
                                                                                                   {
                                                                                                      §§push(this.eventIcon);
                                                                                                      if(_loc2_ && _loc3_)
                                                                                                      {
                                                                                                         break;
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr790);
                                                                                             }
                                                                                             §§goto(addr895);
                                                                                          }
                                                                                          addr892:
                                                                                          §§goto(addr894);
                                                                                          §§push(this.availabilityLabel);
                                                                                       }
                                                                                       §§push(this.availabilityLabel);
                                                                                       if(!(_loc2_ && Boolean(this)))
                                                                                       {
                                                                                          §§goto(addr885);
                                                                                       }
                                                                                       §§goto(addr895);
                                                                                    }
                                                                                 }
                                                                                 addr759:
                                                                                 this.mouseEnabled = this.mouseChildren = false;
                                                                                 if(_loc3_)
                                                                                 {
                                                                                    TweenMax.to(this.eventImage,0,{"colorMatrixFilter":{
                                                                                       "colorize":12960173,
                                                                                       "amount":1,
                                                                                       "saturation":0,
                                                                                       "brightness":2,
                                                                                       "hue":30
                                                                                    }});
                                                                                    if(_loc3_)
                                                                                    {
                                                                                       addr790:
                                                                                       this.timerGroup.visible = _loc1_ = false;
                                                                                       this.timerGroup.includeInLayout = _loc1_;
                                                                                       if(!_loc2_)
                                                                                       {
                                                                                          §§goto(addr934);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          addr818:
                                                                                          §§push(this.eventHeaderLabel);
                                                                                          §§push(LocaUtils.getString("rcl.citysquare.questselection","rcl.citysquare.questselection.empty.header"));
                                                                                       }
                                                                                       §§goto(addr1070);
                                                                                    }
                                                                                    §§goto(addr945);
                                                                                 }
                                                                                 addr850:
                                                                                 §§push(this.eventImage);
                                                                                 if(_loc3_)
                                                                                 {
                                                                                    §§push("gui_popup_citysquare_general");
                                                                                    if(!(_loc2_ && _loc2_))
                                                                                    {
                                                                                       §§pop().dynaLibName = §§pop();
                                                                                       if(_loc3_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr868:
                                                                                    §§pop().dynaBmpSourceName = §§pop();
                                                                                    if(!(_loc2_ && _loc3_))
                                                                                    {
                                                                                       §§goto(addr876);
                                                                                    }
                                                                                    §§goto(addr934);
                                                                                 }
                                                                                 §§goto(addr868);
                                                                                 §§push("no_event_polaroid");
                                                                              }
                                                                              §§pop().dynaLibName = §§pop();
                                                                              if(!_loc2_)
                                                                              {
                                                                                 addr398:
                                                                                 §§push(this.timerBarIcon);
                                                                              }
                                                                              §§goto(addr876);
                                                                           }
                                                                           addr401:
                                                                           §§pop().dynaBmpSourceName = "timer_clock";
                                                                           if(_loc3_ || _loc2_)
                                                                           {
                                                                              §§push(this.eventHeaderLabel);
                                                                              if(!_loc3_)
                                                                              {
                                                                                 addr617:
                                                                                 §§push(LocaUtils.getString("rcl.citysquare.questselection","rcl.citysquare.questselection.upcomming.header"));
                                                                                 if(!(_loc2_ && _loc3_))
                                                                                 {
                                                                                    addr628:
                                                                                    §§pop().text = §§pop();
                                                                                    if(_loc3_)
                                                                                    {
                                                                                       §§goto(addr631);
                                                                                    }
                                                                                    §§goto(addr945);
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§goto(addr759);
                                                                        }
                                                                        this.timerGroup.includeInLayout = this.timerGroup.visible = false;
                                                                        if(!(_loc2_ && _loc3_))
                                                                        {
                                                                           §§goto(addr895);
                                                                        }
                                                                        §§goto(addr945);
                                                                     }
                                                                     addr638:
                                                                     §§pop().dynaLibName = §§pop();
                                                                     if(!(_loc2_ && _loc2_))
                                                                     {
                                                                        §§push(this.eventIcon);
                                                                        if(!(_loc2_ && _loc3_))
                                                                        {
                                                                           §§goto(addr631);
                                                                        }
                                                                        break;
                                                                     }
                                                                     §§goto(addr718);
                                                                  }
                                                                  addr635:
                                                                  §§push("gui_popups_paperPopup");
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§goto(addr638);
                                                                  }
                                                                  §§goto(addr631);
                                                               }
                                                               §§push(this.availabilityLabel);
                                                               if(!_loc2_)
                                                               {
                                                                  §§push(1);
                                                                  if(_loc3_)
                                                                  {
                                                                     §§pop().maxDisplayedLines = §§pop();
                                                                     if(_loc3_ || _loc1_)
                                                                     {
                                                                        §§push(this.progressBar);
                                                                        if(_loc3_)
                                                                        {
                                                                           §§pop().progress = this._data.currentProgress;
                                                                           if(!(_loc2_ && _loc3_))
                                                                           {
                                                                              §§push(this.progressBar);
                                                                              if(!_loc2_)
                                                                              {
                                                                                 §§pop().label = Math.floor(this._data.currentProgress * 100) + "%";
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    §§push(this.progressBar);
                                                                                    if(_loc3_ || _loc1_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr876);
                                                                              }
                                                                              §§push(ProgressBarComponent.YELLOW_BAR);
                                                                              if(!(_loc2_ && Boolean(this)))
                                                                              {
                                                                                 §§pop().barColours = §§pop();
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    this.timerGroup.visible = _loc1_ = true;
                                                                                    this.timerGroup.includeInLayout = _loc1_;
                                                                                    if(_loc3_ || _loc2_)
                                                                                    {
                                                                                       §§goto(addr934);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr818);
                                                                                    }
                                                                                 }
                                                                                 addr512:
                                                                                 §§push(this.availabilityLabel);
                                                                                 if(_loc3_ || _loc3_)
                                                                                 {
                                                                                    §§push(LocaUtils.getString("rcl.citysquare.questselection","rcl.citysquare.questselection.state.available"));
                                                                                    if(!(_loc2_ && Boolean(this)))
                                                                                    {
                                                                                       §§goto(addr539);
                                                                                    }
                                                                                    §§goto(addr731);
                                                                                 }
                                                                                 §§goto(addr722);
                                                                                 §§goto(addr722);
                                                                              }
                                                                              §§goto(addr585);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr398);
                                                                           }
                                                                        }
                                                                        §§goto(addr583);
                                                                     }
                                                                     §§goto(addr572);
                                                                  }
                                                                  §§goto(addr756);
                                                               }
                                                               §§goto(addr748);
                                                            }
                                                            addr455:
                                                            §§pop().dynaLibName = §§pop();
                                                            if(!_loc2_)
                                                            {
                                                               §§push(this.eventIcon);
                                                               if(_loc3_)
                                                               {
                                                                  §§push("new_icon");
                                                                  if(!_loc2_)
                                                                  {
                                                                     addr465:
                                                                     §§pop().dynaBmpSourceName = §§pop();
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§push(this.eventIcon);
                                                                        if(!_loc2_)
                                                                        {
                                                                           addr809:
                                                                           §§push(this.eventIcon);
                                                                           if(!(_loc2_ && _loc2_))
                                                                           {
                                                                              §§push(true);
                                                                              if(_loc3_)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    _loc1_ = §§pop();
                                                                                    if(!_loc2_)
                                                                                    {
                                                                                       §§pop().visible = §§pop();
                                                                                       if(_loc3_ || _loc2_)
                                                                                       {
                                                                                          §§push(_loc1_);
                                                                                          if(_loc3_)
                                                                                          {
                                                                                             if(_loc3_ || _loc2_)
                                                                                             {
                                                                                                §§pop().includeInLayout = §§pop();
                                                                                                if(!_loc2_)
                                                                                                {
                                                                                                   §§goto(addr512);
                                                                                                }
                                                                                                §§goto(addr581);
                                                                                             }
                                                                                             addr715:
                                                                                             §§pop().includeInLayout = §§pop();
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                §§goto(addr585);
                                                                                             }
                                                                                             §§goto(addr892);
                                                                                          }
                                                                                          addr815:
                                                                                          §§pop().includeInLayout = §§pop();
                                                                                          if(_loc2_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr876);
                                                                                          addr814:
                                                                                       }
                                                                                       addr709:
                                                                                       §§push(_loc1_);
                                                                                       if(_loc3_)
                                                                                       {
                                                                                          if(_loc3_)
                                                                                          {
                                                                                             §§goto(addr715);
                                                                                          }
                                                                                          §§goto(addr876);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§goto(addr814);
                                                                                       }
                                                                                    }
                                                                                    addr701:
                                                                                    §§pop().visible = §§pop();
                                                                                    if(!(_loc2_ && _loc3_))
                                                                                    {
                                                                                       §§goto(addr709);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr813:
                                                                                       §§push(_loc1_);
                                                                                    }
                                                                                    §§goto(addr815);
                                                                                 }
                                                                                 addr693:
                                                                                 _loc1_ = §§pop();
                                                                                 if(_loc3_ || _loc1_)
                                                                                 {
                                                                                    §§goto(addr701);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr812:
                                                                                    §§pop().visible = §§pop();
                                                                                 }
                                                                                 §§goto(addr813);
                                                                              }
                                                                              addr810:
                                                                              §§goto(addr812);
                                                                              _loc1_ = §§pop();
                                                                              §§push(_loc1_);
                                                                           }
                                                                           §§goto(addr810);
                                                                           §§push(false);
                                                                        }
                                                                        §§goto(addr635);
                                                                     }
                                                                     §§goto(addr818);
                                                                  }
                                                                  §§goto(addr638);
                                                               }
                                                            }
                                                            §§goto(addr945);
                                                         }
                                                         §§push(this.eventIcon);
                                                         if(!(_loc2_ && _loc2_))
                                                         {
                                                            §§push(true);
                                                            if(_loc3_ || _loc1_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc3_)
                                                               {
                                                                  §§goto(addr693);
                                                               }
                                                               §§goto(addr812);
                                                            }
                                                            §§goto(addr810);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr809);
                                                         }
                                                      }
                                                      addr865:
                                                      §§goto(addr759);
                                                      §§push(this.eventImage);
                                                   }
                                                   §§pop().text = §§pop();
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      §§push(this.eventImage);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§pop().dynaSWFFileName = null;
                                                         if(_loc3_ || _loc1_)
                                                         {
                                                            §§goto(addr850);
                                                         }
                                                         §§goto(addr865);
                                                      }
                                                      §§goto(addr759);
                                                   }
                                                   §§goto(addr892);
                                                }
                                                §§goto(addr207);
                                                §§push(§§pop() + ".layer.name");
                                             }
                                             §§push(LocaUtils);
                                             §§push("rcl.citysquarequests.");
                                             if(_loc3_)
                                             {
                                                §§push(§§pop() + this._data.localePackId);
                                             }
                                             §§push("rcl.citysquarequests.");
                                             if(_loc3_ || _loc1_)
                                             {
                                                §§push(§§pop() + this._data.localePackId);
                                                if(_loc3_)
                                                {
                                                   §§push(§§pop() + ".layer.name");
                                                }
                                             }
                                             §§push(§§pop().getString(§§pop(),§§pop()));
                                             if(!_loc2_)
                                             {
                                                §§pop().text = §§pop();
                                                if(_loc3_)
                                                {
                                                   §§push(this.eventIcon);
                                                   if(!_loc2_)
                                                   {
                                                      §§push("gui_popups_paperPopup");
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         §§goto(addr455);
                                                      }
                                                      §§goto(addr465);
                                                   }
                                                   §§goto(addr631);
                                                }
                                                §§goto(addr606);
                                             }
                                             else
                                             {
                                                §§goto(addr628);
                                             }
                                          case 1:
                                             §§push(this.timerBarIcon);
                                             if(!_loc2_)
                                             {
                                                §§push("gui_popups_residentialPopup");
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr395);
                                                }
                                             }
                                             §§goto(addr401);
                                          case 2:
                                             §§push(this.eventHeaderLabel);
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§goto(addr617);
                                             }
                                             §§goto(addr818);
                                          case 3:
                                             §§push(this.eventIcon);
                                             break;
                                          default:
                                             §§push(§§findproperty(RamaCityError));
                                             §§push(this + "unknown state: ");
                                             if(!_loc2_)
                                             {
                                                §§push(§§pop() + this._data.state);
                                             }
                                             throw new §§pop().RamaCityError(§§pop());
                                       }
                                       §§goto(addr809);
                                       §§push(this.eventIcon);
                                    }
                                    else
                                    {
                                       §§push(EventSelectionVo.STATE_AVAILABLE);
                                       if(_loc2_)
                                       {
                                       }
                                       addr1050:
                                       if(§§pop() !== _loc1_)
                                       {
                                          §§push(4);
                                       }
                                       §§goto(addr1064);
                                    }
                                    addr1051:
                                    §§push(3);
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§goto(addr1059);
                                    }
                                    §§goto(addr1064);
                                 }
                                 addr1009:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc2_ && _loc3_)
                                    {
                                       addr1036:
                                       §§push(2);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(EventSelectionVo.STATE_UPCOMING);
                                    if(!_loc2_)
                                    {
                                       §§push(_loc1_);
                                       if(!_loc2_)
                                       {
                                          addr1028:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                §§goto(addr1036);
                                             }
                                          }
                                          else
                                          {
                                             §§push(EventSelectionVo.EMPTY_SLOT);
                                          }
                                          §§goto(addr1051);
                                       }
                                    }
                                    §§goto(addr1050);
                                 }
                                 §§goto(addr1064);
                              }
                              §§push(_loc1_);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§goto(addr1009);
                              }
                              §§goto(addr1028);
                           }
                           §§push(1);
                           if(_loc2_)
                           {
                              §§goto(addr1059);
                           }
                           §§goto(addr1064);
                           addr172:
                        }
                     }
                     addr49:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           this._dirty = false;
                           addr117:
                           if(!_loc2_)
                           {
                              TweenMax.killDelayedCallsTo(this.updateTimer);
                              if(!(_loc2_ && _loc2_))
                              {
                                 this.mouseChildren = _loc1_ = true;
                                 this.mouseEnabled = _loc1_;
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr161);
                              }
                              §§push(this._data);
                           }
                           §§push(this.eventImage);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              addr129:
                              addr128:
                              §§push(this._data.gfxPackId.toString() + "_gui_popup_events");
                              if(!_loc2_)
                              {
                                 §§pop().dynaLibName = §§pop();
                                 if(_loc3_ || _loc1_)
                                 {
                                 }
                                 §§goto(addr161);
                              }
                              addr147:
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc2_ && _loc1_)
                              {
                              }
                              §§goto(addr172);
                           }
                           addr157:
                           §§pop().filters = [];
                           if(_loc3_)
                           {
                           }
                           §§goto(addr161);
                        }
                        addr142:
                        §§push(this.eventImage);
                        if(!_loc2_)
                        {
                           §§goto(addr147);
                           §§push("preview");
                        }
                        §§goto(addr157);
                     }
                     §§goto(addr934);
                  }
               }
               §§goto(addr49);
               §§push(§§pop());
            }
            if(§§pop().state != EventSelectionVo.EMPTY_SLOT)
            {
               if(_loc3_ || _loc1_)
               {
                  §§push(this.eventImage);
                  if(!_loc2_)
                  {
                     §§push(this._data);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(§§pop().gfxPackId);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§pop().dynaSWFFileName = §§pop().toString();
                           if(_loc3_)
                           {
                              §§goto(addr117);
                           }
                        }
                        §§goto(addr129);
                     }
                     §§goto(addr128);
                  }
                  §§goto(addr117);
               }
               §§goto(addr142);
            }
            §§goto(addr161);
         }
         §§goto(addr117);
         §§push(this.eventImage);
      }
      
      private function updateTimer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._data);
            §§push(this._data.remainingTime);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() - 1000);
            }
            §§pop().remainingTime = §§pop();
            if(!(_loc2_ && Boolean(this)))
            {
               this.setTimer();
               if(_loc2_ && _loc1_)
               {
               }
            }
            §§goto(addr65);
         }
         TweenMax.delayedCall(1,this.updateTimer);
         addr65:
      }
      
      private function setTimer() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:* = NaN;
         if(!(_loc4_ && Boolean(_loc1_)))
         {
            if(this._data)
            {
               if(_loc3_)
               {
                  §§push(LocaUtils);
                  §§push(this._data.remainingTime);
                  if(!_loc4_)
                  {
                     §§push(§§pop() / 1000);
                  }
                  §§push(§§pop().getDaysFromSeconds(§§pop()));
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                     }
                     addr106:
                     addr104:
                     if(§§pop() - _loc2_ < 0)
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§push(this.progressBar);
                           if(!_loc4_)
                           {
                              §§push(LocaUtils);
                              §§push("rcl.misc.timeconventions");
                              §§push("rcl.misc.timeconventions.specificDays");
                              §§push(">");
                              if(_loc3_)
                              {
                                 §§push(§§pop() + _loc1_);
                              }
                              §§push(§§pop().getString(§§pop(),§§pop(),null));
                              if(_loc3_)
                              {
                                 §§pop().label = §§pop();
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              addr167:
                              §§push(LocaUtils);
                              §§push(this._data.remainingTime);
                              if(_loc3_)
                              {
                                 §§push(§§pop() / 1000);
                              }
                              §§push(§§pop().getDuration(§§pop()));
                           }
                           addr176:
                           §§pop().label = §§pop();
                           if(_loc4_ && Boolean(_loc2_))
                           {
                           }
                        }
                        addr150:
                     }
                     else
                     {
                        §§push(this.progressBar);
                        if(!_loc4_)
                        {
                           §§push(LocaUtils.getString("rcl.misc.timeconventions","rcl.misc.timeconventions.specificDays",[_loc1_]));
                           if(!_loc4_)
                           {
                              §§pop().label = §§pop();
                              if(_loc3_)
                              {
                                 §§goto(addr150);
                              }
                           }
                           else
                           {
                              §§goto(addr176);
                           }
                        }
                     }
                     §§pop().progress = this._data.currentProgress;
                  }
                  _loc1_ = §§pop();
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(_loc1_);
                     if(!_loc4_)
                     {
                        if(§§pop() >= 2)
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(LocaUtils);
                              §§push(this._data.remainingTime);
                              if(!_loc4_)
                              {
                                 §§push(§§pop() / 1000);
                              }
                              §§push(§§pop().getExactDaysFromSecond(§§pop()));
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(_loc3_ || _loc3_)
                                 {
                                    _loc2_ = §§pop();
                                    if(!_loc4_)
                                    {
                                       §§push(_loc1_);
                                    }
                                 }
                              }
                              §§goto(addr106);
                           }
                        }
                        else
                        {
                           §§push(this.progressBar);
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              §§goto(addr167);
                           }
                        }
                        §§goto(addr106);
                     }
                     §§goto(addr104);
                  }
               }
               §§goto(addr150);
            }
            return;
         }
         §§goto(addr106);
         §§push(this.progressBar);
      }
      
      public function get eventQuestId() : Number
      {
         return this._data.configId;
      }
      
      private function get upcomingText() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = "";
         if(!(_loc3_ && _loc3_))
         {
            §§push(LocaUtils);
            §§push(this._data.remainingTime);
            if(!_loc3_)
            {
               §§push(§§pop() / 1000);
            }
            if(§§pop().getDaysFromSeconds(§§pop()) > 1)
            {
               if(_loc2_ || _loc2_)
               {
                  §§push(LocaUtils);
                  §§push("rcl.citysquare.questselection");
                  §§push("rcl.citysquare.questselection.state.upcomming.days");
                  §§push(LocaUtils);
                  §§push(this._data.remainingTime);
                  if(_loc2_)
                  {
                     §§push(§§pop() / 1000);
                  }
                  §§push(§§pop().getString(§§pop(),§§pop(),[§§pop().getDaysFromSeconds(§§pop())]));
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        addr145:
                        _loc1_ = §§pop();
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr167);
                  }
                  _loc1_ = §§pop();
                  if(_loc2_)
                  {
                  }
               }
            }
            else
            {
               §§push(LocaUtils);
               §§push(this._data.remainingTime);
               if(_loc2_ || _loc2_)
               {
                  §§push(§§pop() / 1000);
               }
               if(§§pop().getHoursFromSeconds(§§pop()) > 1)
               {
                  if(_loc2_)
                  {
                     §§push(LocaUtils);
                     §§push("rcl.citysquare.questselection");
                     §§push("rcl.citysquare.questselection.state.upcomming.hours");
                     §§push(LocaUtils);
                     §§push(this._data.remainingTime);
                     if(_loc2_ || _loc3_)
                     {
                        §§push(§§pop() / 1000);
                     }
                     §§push(§§pop().getString(§§pop(),§§pop(),[§§pop().getHoursFromSeconds(§§pop())]));
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(§§pop());
                        if(!(_loc3_ && _loc3_))
                        {
                           _loc1_ = §§pop();
                           if(_loc3_ && _loc2_)
                           {
                           }
                        }
                        else
                        {
                           §§goto(addr145);
                        }
                        §§goto(addr167);
                     }
                     §§goto(addr185);
                  }
               }
               else
               {
                  §§push(LocaUtils.getString("rcl.citysquare.questselection","rcl.citysquare.questselection.state.upcomming.underonehourleft"));
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr145);
                     }
                  }
               }
            }
            addr151:
            if(§§pop() == "")
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  addr167:
                  §§push(§§findproperty(RamaCityError));
                  §§push(this + "invalid time left? ms:");
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§push(§§pop() + this._data.remainingTime);
                  }
                  throw new §§pop().RamaCityError(§§pop());
               }
            }
            addr185:
            return §§pop();
            §§push(_loc1_);
         }
         §§push(_loc1_);
         if(!_loc3_)
         {
            §§goto(addr151);
         }
         §§goto(addr185);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(this._data);
            if(_loc2_ || _loc3_)
            {
               if(§§pop())
               {
                  if(_loc2_ || Boolean(param1))
                  {
                     §§push(this._data);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(§§pop().state);
                        if(_loc2_)
                        {
                           §§push(EventSelectionVo.STATE_UPCOMING);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(!§§pop());
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc3_ && _loc2_)
                                       {
                                       }
                                    }
                                 }
                                 addr109:
                                 if(§§pop())
                                 {
                                    if(!_loc3_)
                                    {
                                       addr112:
                                       dispatchEvent(new Event(ITEM_CLICKED,true));
                                    }
                                 }
                              }
                              §§pop();
                              if(_loc3_)
                              {
                              }
                              §§goto(addr112);
                           }
                           addr105:
                           §§push(§§pop() == §§pop());
                           if(!_loc3_)
                           {
                              §§push(!§§pop());
                           }
                           §§goto(addr109);
                        }
                        addr103:
                        §§goto(addr105);
                        §§push(EventSelectionVo.EMPTY_SLOT);
                     }
                  }
                  §§push(this._data);
               }
            }
            §§goto(addr103);
            §§push(§§pop().state);
         }
      }
      
      private function onRemoved(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            TweenMax.killDelayedCallsTo(this.updateTimer);
         }
      }
      
      override public function get measuredWidth() : Number
      {
         return this.minWidth;
      }
      
      private function _CitySquareEventSelectionItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr80:
            _loc1_.document = this;
            §§goto(addr83);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_Group1_c()];
            if(_loc2_ || _loc3_)
            {
            }
            addr83:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr80);
            }
         }
         §§goto(addr80);
      }
      
      private function _CitySquareEventSelectionItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_Group2_i(),this._CitySquareEventSelectionItemRenderer_Group3_i(),this._CitySquareEventSelectionItemRenderer_Group4_i()];
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr79);
            }
         }
         addr79:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 190;
            if(_loc2_ || Boolean(this))
            {
            }
            addr102:
            BindingManager.executeBindings(this,"headerGroup",this.headerGroup);
            §§goto(addr108);
         }
         _loc1_.height = 30;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_BlueBarComponent1_i(),this._CitySquareEventSelectionItemRenderer_VGroup2_c()];
               if(_loc2_)
               {
                  _loc1_.id = "headerGroup";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr108:
               return _loc1_;
            }
            §§goto(addr102);
         }
         this.headerGroup = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr102);
      }
      
      private function _CitySquareEventSelectionItemRenderer_BlueBarComponent1_i() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr68);
            }
            _loc1_.id = "blueBar";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr68);
            }
            _loc1_.document = this;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr68);
            }
         }
         BindingManager.executeBindings(this,"blueBar",this.blueBar);
         addr68:
         this.blueBar = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
                  addr63:
                  _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_LocaLabel1_i()];
                  if(!_loc3_)
                  {
                     addr70:
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  §§goto(addr63);
               }
               §§goto(addr70);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "emergencyComingSoonBarLabel";
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_)
               {
                  _loc1_.percentWidth = 90;
                  if(!_loc2_)
                  {
                     _loc1_.id = "eventHeaderLabel";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr75);
                  }
                  §§goto(addr69);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr64:
            this.eventHeaderLabel = _loc1_;
            if(_loc3_)
            {
               addr69:
               BindingManager.executeBindings(this,"eventHeaderLabel",this.eventHeaderLabel);
            }
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 84;
            if(_loc3_)
            {
               _loc1_.width = 185;
               if(!_loc2_)
               {
                  _loc1_.top = 244;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_StickyNoteComponent1_c()];
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.id = "bottomPostitGroup";
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr86);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr86:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr101);
               }
            }
         }
         this.bottomPostitGroup = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr101:
            BindingManager.executeBindings(this,"bottomPostitGroup",this.bottomPostitGroup);
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _CitySquareEventSelectionItemRenderer_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && Boolean(this))
               {
               }
               addr67:
               _loc1_.document = this;
            }
            §§goto(addr70);
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitySquareEventSelectionItemRenderer_Array8_c);
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr70:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _CitySquareEventSelectionItemRenderer_Array8_c() : Array
      {
         return [this._CitySquareEventSelectionItemRenderer_VGroup3_c()];
      }
      
      private function _CitySquareEventSelectionItemRenderer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr112);
                  }
                  §§goto(addr102);
               }
            }
            §§goto(addr66);
         }
         _loc1_.gap = 3;
         if(_loc2_ || _loc2_)
         {
            addr66:
            _loc1_.height = 44;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.top = -6;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_LocaLabel2_i(),this._CitySquareEventSelectionItemRenderer_HGroup1_i()];
                  if(!_loc3_)
                  {
                     addr102:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                           §§goto(addr112);
                        }
                     }
                     §§goto(addr112);
                  }
               }
            }
            §§goto(addr112);
         }
         addr112:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 96;
            if(!_loc2_)
            {
               _loc1_.styleName = "flavorText";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!_loc2_)
                  {
                     _loc1_.id = "availabilityLabel";
                     if(_loc2_)
                     {
                     }
                  }
                  addr89:
                  BindingManager.executeBindings(this,"availabilityLabel",this.availabilityLabel);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr89);
               }
            }
            this.availabilityLabel = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr89);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.width = 130;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.maxWidth = 130;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.gap = 4;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr123);
               }
               §§goto(addr61);
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr107);
            }
            §§goto(addr117);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc3_))
         {
            addr61:
            _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_BriskImageDynaLib1_i(),this._CitySquareEventSelectionItemRenderer_ProgressBarComponent1_i()];
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "timerGroup";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  addr107:
                  this.timerGroup = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                     addr117:
                     BindingManager.executeBindings(this,"timerGroup",this.timerGroup);
                  }
               }
            }
            addr123:
            return _loc1_;
         }
         §§goto(addr107);
      }
      
      private function _CitySquareEventSelectionItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "timer_clock";
               if(_loc3_)
               {
               }
               addr79:
               BindingManager.executeBindings(this,"timerBarIcon",this.timerBarIcon);
               §§goto(addr85);
            }
            addr64:
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr74);
            }
            §§goto(addr79);
         }
         _loc1_.id = "timerBarIcon";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr64);
               }
            }
            addr74:
            this.timerBarIcon = _loc1_;
            if(_loc2_)
            {
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _CitySquareEventSelectionItemRenderer_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 100;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.id = "progressBar";
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
            }
         }
         addr74:
         this.progressBar = _loc1_;
         if(_loc3_ || _loc2_)
         {
            addr84:
            BindingManager.executeBindings(this,"progressBar",this.progressBar);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_Group4_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.top = 34;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.mxmlContent = [this._CitySquareEventSelectionItemRenderer_BriskImageDynaLib2_i(),this._CitySquareEventSelectionItemRenderer_BriskImageDynaLib3_i(),this._CitySquareEventSelectionItemRenderer_BriskImageDynaLib4_i(),this._CitySquareEventSelectionItemRenderer_BriskImageDynaLib5_i()];
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr106:
                  BindingManager.executeBindings(this,"mainPartGroup",this.mainPartGroup);
                  §§goto(addr112);
               }
            }
         }
         _loc1_.id = "mainPartGroup";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr112);
               }
            }
            this.mainPartGroup = _loc1_;
            if(_loc2_ || _loc2_)
            {
            }
            addr112:
            return _loc1_;
         }
         §§goto(addr106);
      }
      
      private function _CitySquareEventSelectionItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc2_ && _loc2_)
               {
               }
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr79:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr100);
                  }
               }
            }
            this.polaroidframe = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"polaroidframe",this.polaroidframe);
            }
            addr100:
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "polaroidframe";
            if(_loc3_)
            {
               §§goto(addr62);
            }
         }
         §§goto(addr79);
      }
      
      private function _CitySquareEventSelectionItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.height = 211;
            if(!_loc3_)
            {
               _loc1_.width = 169;
               if(_loc2_)
               {
                  _loc1_.top = 9;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.horizontalCenter = -1;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr88:
                     this.eventImage = _loc1_;
                     if(!_loc3_)
                     {
                        addr93:
                        BindingManager.executeBindings(this,"eventImage",this.eventImage);
                     }
                  }
               }
               addr78:
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr88);
               }
               §§goto(addr93);
            }
            _loc1_.id = "eventImage";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr93);
               }
               §§goto(addr88);
            }
            §§goto(addr78);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = 90;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr98);
            }
            _loc1_.visible = false;
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(_loc2_)
               {
               }
               §§goto(addr98);
            }
            _loc1_.dynaBmpSourceName = "locked_gfx";
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "lockedGfx";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr98);
                  }
                  addr93:
                  this.lockedGfx = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr98);
                  }
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr93);
         }
         addr98:
         BindingManager.executeBindings(this,"lockedGfx",this.lockedGfx);
         return _loc1_;
      }
      
      private function _CitySquareEventSelectionItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.left = -5;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.top = -4;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "eventIcon";
                  if(_loc2_)
                  {
                  }
                  addr67:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr84);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr67);
                  }
               }
               §§goto(addr84);
            }
         }
         BindingManager.executeBindings(this,"eventIcon",this.eventIcon);
         addr84:
         this.eventIcon = _loc1_;
         if(_loc2_ && _loc2_)
         {
         }
         return _loc1_;
      }
      
      public function ___CitySquareEventSelectionItemRenderer_ItemRenderer1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.onRemoved(param1);
         }
      }
      
      public function ___CitySquareEventSelectionItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.onClick(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get availabilityLabel() : LocaLabel
      {
         return this._396715431availabilityLabel;
      }
      
      public function set availabilityLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._396715431availabilityLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"availabilityLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._396715431availabilityLabel = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get blueBar() : BlueBarComponent
      {
         return this._15876775blueBar;
      }
      
      public function set blueBar(param1:BlueBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._15876775blueBar;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._15876775blueBar = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blueBar",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomPostitGroup() : Group
      {
         return this._221873225bottomPostitGroup;
      }
      
      public function set bottomPostitGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._221873225bottomPostitGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._221873225bottomPostitGroup = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomPostitGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get eventHeaderLabel() : LocaLabel
      {
         return this._669363565eventHeaderLabel;
      }
      
      public function set eventHeaderLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._669363565eventHeaderLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr77);
         }
         this._669363565eventHeaderLabel = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventHeaderLabel",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventIcon() : BriskImageDynaLib
      {
         return this._31082035eventIcon;
      }
      
      public function set eventIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._31082035eventIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._31082035eventIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventIcon",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventImage() : BriskImageDynaLib
      {
         return this._963827425eventImage;
      }
      
      public function set eventImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._963827425eventImage;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._963827425eventImage = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventImage",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerGroup() : Group
      {
         return this._1161933810headerGroup;
      }
      
      public function set headerGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1161933810headerGroup;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1161933810headerGroup = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerGroup",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockedGfx() : BriskImageDynaLib
      {
         return this._924938225lockedGfx;
      }
      
      public function set lockedGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._924938225lockedGfx;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._924938225lockedGfx = param1;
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockedGfx",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainPartGroup() : Group
      {
         return this._1950311277mainPartGroup;
      }
      
      public function set mainPartGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1950311277mainPartGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainPartGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1950311277mainPartGroup = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidframe() : BriskImageDynaLib
      {
         return this._2085991647polaroidframe;
      }
      
      public function set polaroidframe(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2085991647polaroidframe;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2085991647polaroidframe = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidframe",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : ProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131509414progressBar;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1131509414progressBar = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get timerBarIcon() : BriskImageDynaLib
      {
         return this._1574849497timerBarIcon;
      }
      
      public function set timerBarIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1574849497timerBarIcon;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1574849497timerBarIcon = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerBarIcon",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerGroup() : HGroup
      {
         return this._1639236154timerGroup;
      }
      
      public function set timerGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1639236154timerGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1639236154timerGroup = param1;
                  if(_loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerGroup",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
   }
}

