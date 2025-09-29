package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeStepDetailViewVo;
   import net.bigpoint.cityrama.view.citysquare.ui.components.events.CitysquareRewardPreviewButtonPressedEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ChallengeItemComponent extends ItemRenderer
   {
      private var _1776052574allGroup:VGroup;
      
      private var _585062481challengeLabel:LocaLabel;
      
      private var _1171630409challengeTypeLabel:LocaLabel;
      
      private var _1354855362goodGroup:HGroup;
      
      private var _2124921301rewardPreviewButton:MultistateButton;
      
      private var _1534234548slot1Group:Group;
      
      private var _2113293960slot1bg:BriskImageDynaLib;
      
      private var _644259718slot1item:BriskImageDynaLib;
      
      private var _1505605397slot2Group:Group;
      
      private var _2113292999slot2bg:BriskImageDynaLib;
      
      private var _645183239slot2item:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dataDirty:Boolean;
      
      public function ChallengeItemComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
               }
            }
            addr75:
            this.addEventListener("creationComplete",this.___ChallengeItemComponent_ItemRenderer1_creationComplete);
            §§goto(addr80);
         }
         this.autoDrawBackground = false;
         if(!_loc1_)
         {
            this.percentHeight = 100;
            if(_loc2_ || _loc2_)
            {
               this.percentWidth = 100;
               if(_loc2_)
               {
               }
            }
            this.mxmlContent = [this._ChallengeItemComponent_StickyNoteComponent1_c()];
            if(_loc2_)
            {
            }
            addr80:
            return;
         }
         §§goto(addr75);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.data = param1;
            if(_loc2_ || Boolean(param1))
            {
               this._dataDirty = true;
               if(_loc3_ && _loc2_)
               {
               }
            }
            invalidateProperties();
         }
      }
      
      private function checkHeight() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            invalidateSize();
         }
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.measure();
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr44);
         }
         this.height = this.allGroup.measuredHeight + 5;
         addr44:
      }
      
      override protected function commitProperties() : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc1_:EventChallengeDetailViewVo = null;
         var _loc2_:* = 0;
         var _loc3_:* = null;
         var _loc4_:EventChallengeStepDetailViewVo = null;
         var _loc5_:* = null;
         var _loc6_:* = null;
         if(!_loc11_)
         {
            §§push(this.data);
            if(!(_loc11_ && Boolean(_loc3_)))
            {
               addr109:
               §§push(§§pop());
               if(!_loc11_)
               {
                  if(§§pop())
                  {
                     if(_loc10_ || Boolean(_loc3_))
                     {
                     }
                     addr73:
                     §§push(§§pop());
                     if(_loc10_ || Boolean(this))
                     {
                     }
                     addr91:
                     §§pop();
                     if(_loc10_ || Boolean(_loc2_))
                     {
                     }
                     addr117:
                     this._dataDirty = false;
                     addr120:
                     _loc1_ = this.data as EventChallengeDetailViewVo;
                     if(!_loc11_)
                     {
                        §§push(0);
                        if(!_loc11_)
                        {
                           _loc2_ = §§pop();
                           if(!_loc11_)
                           {
                              §§push(LocaUtils.getString("rcl.citysquare.popup.events","rcl.citysquare.popup.events.challenge.header2"));
                              if(!(_loc11_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop());
                                 if(_loc10_)
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc10_)
                                    {
                                       this.slot1Group.visible = false;
                                       if(!(_loc11_ && Boolean(_loc1_)))
                                       {
                                          this.slot2Group.visible = false;
                                          if(_loc10_ || Boolean(_loc2_))
                                          {
                                             this.slot1Group.includeInLayout = false;
                                             if(_loc11_ && Boolean(_loc2_))
                                             {
                                             }
                                             addr195:
                                             §§push(StringUtil.substitute(_loc3_,_loc1_.nbrOfThisChallenge,_loc1_.nbrOfChallengesOverall));
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          addr218:
                                          this.challengeLabel.text = _loc3_;
                                          if(!_loc11_)
                                          {
                                             addr224:
                                             §§push(this.challengeTypeLabel);
                                             §§push(LocaUtils);
                                             §§push("rcl.citysquare.challengetypes");
                                             §§push("rcl.citysquare.challengetypes.");
                                             if(_loc10_)
                                             {
                                                §§push(§§pop() + _loc1_.challengeType);
                                             }
                                             §§pop().text = §§pop().getString(§§pop(),§§pop());
                                          }
                                       }
                                    }
                                    this.slot2Group.includeInLayout = false;
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       §§goto(addr195);
                                    }
                                    §§goto(addr224);
                                 }
                                 §§push(§§pop());
                              }
                              _loc3_ = §§pop();
                              if(!(_loc11_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr218);
                              }
                           }
                        }
                        §§goto(addr237);
                     }
                     addr237:
                     for each(_loc4_ in _loc1_.listOfSteps)
                     {
                        §§push(_loc4_.targetGoodIsEventGood);
                        if(_loc10_)
                        {
                           if(§§pop())
                           {
                              if(_loc10_ || Boolean(this))
                              {
                                 §§push(LocaUtils.getString(String("rcl.citysquarequests." + _loc1_.eventLocaleId.toString()),String("rcl.citysquarequests." + _loc1_.eventLocaleId.toString() + ".goods.goodname." + _loc4_.gfxId)));
                                 if(_loc10_)
                                 {
                                    §§push(§§pop());
                                    if(_loc10_ || Boolean(_loc1_))
                                    {
                                    }
                                    addr341:
                                    §§push(§§pop());
                                 }
                                 _loc5_ = §§pop();
                                 if(_loc10_ || Boolean(this))
                                 {
                                    addr328:
                                    §§push(LocaUtils.getString("rcl.citysquare.popup.tooltips","rcl.citysquare.popup.tooltips.challengestepgoodpreview",[_loc5_]));
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr341);
                                    }
                                 }
                                 addr541:
                                 this.slot1Group.includeInLayout = true;
                                 if(_loc10_)
                                 {
                                    addr547:
                                    this.slot1Group.toolTip = _loc6_;
                                    if(_loc11_)
                                    {
                                    }
                                    addr803:
                                    _loc2_++;
                                    continue;
                                 }
                                 addr705:
                                 addr694:
                                 addr692:
                                 §§push(this.slot2item);
                                 §§push("small_");
                                 if(!(_loc11_ && Boolean(this)))
                                 {
                                    addr702:
                                    §§push(§§pop() + _loc4_.gfxId);
                                 }
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    addr716:
                                    this.slot2bg.dynaBmpSourceName = "ressource_cardboard_mini";
                                    addr713:
                                    if(_loc10_)
                                    {
                                       addr719:
                                       this.slot2Group.visible = true;
                                       if(_loc10_)
                                       {
                                          this.slot2Group.includeInLayout = true;
                                          if(_loc10_)
                                          {
                                          }
                                       }
                                       addr742:
                                    }
                                    §§goto(addr803);
                                 }
                                 this.slot2Group.toolTip = _loc6_;
                                 if(!(_loc10_ || Boolean(this)))
                                 {
                                    continue;
                                 }
                                 §§goto(addr742);
                              }
                              §§goto(addr803);
                           }
                           else
                           {
                              §§push(LocaUtils);
                              §§push("rcl.goods.goodname");
                              §§push("rcl.goods.goodname.");
                              if(!(_loc11_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop() + _loc4_.localeId);
                              }
                              §§push(§§pop().getString(§§pop(),§§pop()));
                              if(_loc10_)
                              {
                                 §§push(§§pop());
                                 if(_loc10_)
                                 {
                                    _loc5_ = §§pop();
                                    if(!(_loc11_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr328);
                                    }
                                    §§goto(addr713);
                                 }
                              }
                           }
                           _loc6_ = §§pop();
                           if(_loc10_ || Boolean(_loc3_))
                           {
                              §§push(_loc2_);
                              if(_loc10_)
                              {
                                 var _loc9_:* = §§pop();
                                 if(!(_loc11_ && Boolean(_loc1_)))
                                 {
                                    §§push(0);
                                    if(!(_loc11_ && Boolean(_loc3_)))
                                    {
                                       §§push(_loc9_);
                                       if(!_loc11_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc11_)
                                             {
                                                §§push(0);
                                                if(_loc11_)
                                                {
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(1);
                                             if(_loc10_)
                                             {
                                                §§push(_loc9_);
                                             }
                                          }
                                          addr799:
                                       }
                                       if(§§pop() !== §§pop())
                                       {
                                          §§push(2);
                                       }
                                       §§goto(addr799);
                                    }
                                    addr794:
                                    §§goto(addr799);
                                 }
                                 §§push(1);
                                 if(!(_loc11_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr794);
                                 }
                                 §§goto(addr799);
                              }
                              switch(§§pop())
                              {
                                 case 0:
                                    §§push(this.slot1bg);
                                    if(_loc10_ || Boolean(_loc2_))
                                    {
                                       §§push("gui_popups_shopBook");
                                       if(_loc10_)
                                       {
                                          §§pop().dynaLibName = §§pop();
                                          if(!(_loc11_ && Boolean(_loc1_)))
                                          {
                                             §§push(_loc4_.targetGoodIsEventGood);
                                             if(_loc10_)
                                             {
                                             }
                                             addr572:
                                             if(§§pop())
                                             {
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   §§push(this.slot2item);
                                                   if(_loc10_)
                                                   {
                                                      §§push(_loc1_.challengeGfxId);
                                                      if(!_loc11_)
                                                      {
                                                         §§pop().dynaSWFFileName = §§pop().toString();
                                                         if(_loc11_)
                                                         {
                                                         }
                                                      }
                                                      addr598:
                                                      §§push(§§pop().toString() + "_gui_popups_smallGoodIcons");
                                                      if(_loc10_ || Boolean(_loc3_))
                                                      {
                                                         §§pop().dynaLibName = §§pop();
                                                         if(!_loc10_)
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                      §§goto(addr705);
                                                   }
                                                   addr663:
                                                   §§pop().dynaSWFFileName = null;
                                                   if(_loc10_ || Boolean(_loc1_))
                                                   {
                                                      addr672:
                                                      §§push(this.slot2item);
                                                      if(_loc10_)
                                                      {
                                                      }
                                                      §§goto(addr694);
                                                   }
                                                   §§goto(addr719);
                                                }
                                                addr592:
                                                §§push(this.slot2item);
                                                if(_loc10_)
                                                {
                                                   §§goto(addr598);
                                                   §§push(_loc1_.challengeGfxId);
                                                }
                                                §§goto(addr705);
                                             }
                                             else
                                             {
                                                §§push(this.slot2item);
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   §§goto(addr663);
                                                }
                                             }
                                             §§push("gui_popups_smallGoodIcons");
                                             if(!(_loc11_ && Boolean(_loc3_)))
                                             {
                                                addr684:
                                                §§pop().dynaLibName = §§pop();
                                                if(!(_loc11_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr692);
                                                }
                                                §§goto(addr713);
                                             }
                                             §§goto(addr702);
                                          }
                                          §§push(this.slot2item);
                                          if(_loc10_ || Boolean(_loc2_))
                                          {
                                             §§push("small_");
                                             if(!_loc11_)
                                             {
                                                §§push(_loc4_.gfxId);
                                                if(_loc10_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc10_)
                                                   {
                                                      §§pop().dynaBmpSourceName = §§pop();
                                                      if(_loc10_)
                                                      {
                                                         addr633:
                                                         §§push(this.slot2bg);
                                                         if(!(_loc11_ && Boolean(this)))
                                                         {
                                                            addr642:
                                                            §§push("eventgood_cardboard_mini");
                                                            if(_loc10_)
                                                            {
                                                               §§pop().dynaBmpSourceName = §§pop();
                                                               if(_loc10_ || Boolean(_loc2_))
                                                               {
                                                                  addr653:
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr716);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr684);
                                                   }
                                                   §§goto(addr716);
                                                }
                                                §§goto(addr702);
                                             }
                                             §§goto(addr705);
                                          }
                                          else
                                          {
                                             §§goto(addr663);
                                          }
                                       }
                                       addr527:
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc10_)
                                       {
                                          addr530:
                                          this.slot1Group.visible = true;
                                          if(_loc10_ || Boolean(_loc1_))
                                          {
                                             §§goto(addr541);
                                          }
                                          §§goto(addr716);
                                       }
                                       §§goto(addr547);
                                    }
                                    addr468:
                                    §§push("eventgood_cardboard_mini");
                                    if(!(_loc11_ && Boolean(_loc1_)))
                                    {
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc10_)
                                       {
                                          §§goto(addr530);
                                       }
                                       else
                                       {
                                          §§goto(addr633);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr527);
                                    }
                                    §§goto(addr547);
                                 case 1:
                                    §§push(this.slot2bg);
                                    if(!_loc11_)
                                    {
                                       §§push("gui_popups_shopBook");
                                       if(_loc10_)
                                       {
                                          §§pop().dynaLibName = §§pop();
                                          if(_loc10_ || Boolean(_loc1_))
                                          {
                                          }
                                          §§goto(addr653);
                                       }
                                       §§goto(addr716);
                                    }
                                    §§goto(addr642);
                              }
                              §§goto(addr547);
                           }
                           addr570:
                           §§goto(addr572);
                           §§push(_loc4_.targetGoodIsEventGood);
                        }
                        if(§§pop())
                        {
                           if(!(_loc11_ && Boolean(_loc2_)))
                           {
                              §§push(this.slot1item);
                              if(!(_loc11_ && Boolean(_loc2_)))
                              {
                                 §§push(_loc1_.challengeGfxId);
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    §§pop().dynaSWFFileName = §§pop().toString();
                                    if(_loc10_)
                                    {
                                       §§push(this.slot1item);
                                       if(!_loc11_)
                                       {
                                          §§push(_loc1_.challengeGfxId);
                                       }
                                    }
                                    §§goto(addr547);
                                 }
                                 §§push(§§pop().toString() + "_gui_popups_smallGoodIcons");
                                 if(!_loc11_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       §§push(this.slot1item);
                                       if(!(_loc11_ && Boolean(_loc1_)))
                                       {
                                          §§push("small_");
                                          if(!(_loc11_ && Boolean(this)))
                                          {
                                             §§push(_loc4_.gfxId);
                                             if(_loc10_ || Boolean(this))
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(!_loc11_)
                                                {
                                                   §§pop().dynaBmpSourceName = §§pop();
                                                   if(_loc10_)
                                                   {
                                                      §§push(this.slot1bg);
                                                      if(_loc10_)
                                                      {
                                                         §§goto(addr468);
                                                      }
                                                      else
                                                      {
                                                         addr526:
                                                         §§push("ressource_cardboard_mini");
                                                      }
                                                      §§goto(addr527);
                                                   }
                                                   §§goto(addr541);
                                                }
                                                §§goto(addr572);
                                             }
                                             else
                                             {
                                                addr520:
                                                §§push(§§pop() + §§pop());
                                             }
                                          }
                                          else
                                          {
                                             addr510:
                                             §§pop().dynaLibName = §§pop();
                                             if(_loc10_)
                                             {
                                                §§push(this.slot1item);
                                             }
                                          }
                                          §§goto(addr716);
                                       }
                                    }
                                    else
                                    {
                                       addr498:
                                       §§push(this.slot1item);
                                       if(_loc11_ && Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 addr521:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!_loc11_)
                                 {
                                    §§goto(addr526);
                                    §§push(this.slot1bg);
                                 }
                                 else
                                 {
                                    §§goto(addr570);
                                 }
                                 §§goto(addr702);
                              }
                              §§push("gui_popups_smallGoodIcons");
                              if(_loc10_)
                              {
                                 §§goto(addr510);
                              }
                              addr518:
                              §§goto(addr520);
                              §§push(_loc4_.gfxId);
                           }
                           §§goto(addr592);
                        }
                        else
                        {
                           §§push(this.slot1item);
                           if(!(_loc11_ && Boolean(_loc1_)))
                           {
                              §§pop().dynaSWFFileName = null;
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 §§goto(addr498);
                              }
                              §§goto(addr672);
                           }
                        }
                        §§push("small_");
                        if(_loc10_)
                        {
                           §§goto(addr518);
                        }
                        §§goto(addr521);
                     }
                     super.commitProperties();
                     return;
                     §§push(0);
                  }
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(_loc10_ || Boolean(_loc2_))
                  {
                     §§goto(addr91);
                  }
                  addr108:
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     §§goto(addr117);
                  }
                  §§goto(addr120);
               }
               §§goto(addr237);
            }
            §§pop();
            if(!(_loc11_ && Boolean(_loc1_)))
            {
               §§push(this.data is EventChallengeDetailViewVo);
               if(!(_loc11_ && Boolean(this)))
               {
                  §§goto(addr73);
               }
               §§goto(addr109);
            }
            §§goto(addr73);
         }
         §§push(this._dataDirty);
         if(_loc10_ || Boolean(_loc1_))
         {
            §§goto(addr108);
         }
         §§goto(addr109);
      }
      
      private function onCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this.rewardPreviewButton);
            if(_loc2_)
            {
               §§pop().label = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.button.rewardpreview");
               if(!(_loc1_ && _loc1_))
               {
                  §§push(this.rewardPreviewButton);
               }
            }
            §§pop().addEventListener(MouseEvent.CLICK,this.onRewardPreviewClick);
         }
      }
      
      private function onRewardPreviewClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:CitysquareRewardPreviewButtonPressedEvent = new CitysquareRewardPreviewButtonPressedEvent(CitysquareRewardPreviewButtonPressedEvent.PREVIEW_BUTTON_PRESSED,true);
         if(_loc4_)
         {
            _loc2_.challengeNumber = (data as EventChallengeDetailViewVo).nbrOfThisChallenge;
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         dispatchEvent(_loc2_);
         addr41:
      }
      
      private function _ChallengeItemComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 215;
            if(_loc3_)
            {
               _loc1_.height = 210;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr95);
            }
            §§goto(addr57);
         }
         _loc1_.tapeTop = true;
         if(!(_loc2_ && _loc3_))
         {
            addr57:
            _loc1_.tapeBottom = false;
            if(_loc3_)
            {
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ChallengeItemComponent_Array2_c);
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr95);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_Array2_c() : Array
      {
         return [this._ChallengeItemComponent_VGroup1_i()];
      }
      
      private function _ChallengeItemComponent_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.percentHeight = 100;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.mxmlContent = [this._ChallengeItemComponent_LocaLabel1_i(),this._ChallengeItemComponent_Group1_c(),this._ChallengeItemComponent_HGroup2_i(),this._ChallengeItemComponent_MultistateButton1_i()];
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr113);
                     }
                     addr97:
                     this.allGroup = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr113);
                  }
                  _loc1_.id = "allGroup";
                  if(_loc2_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"allGroup",this.allGroup);
            §§goto(addr113);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            addr113:
            return _loc1_;
         }
         §§goto(addr97);
      }
      
      private function _ChallengeItemComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr120);
         }
         _loc1_.top = 4;
         if(_loc3_ || _loc2_)
         {
            _loc1_.text = "notSet challengeLabel";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.styleName = "challengeLabel";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "challengeLabel";
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr109:
                     this.challengeLabel = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr120);
                  }
               }
               §§goto(addr114);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr109);
         }
         addr114:
         BindingManager.executeBindings(this,"challengeLabel",this.challengeLabel);
         addr120:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._ChallengeItemComponent_HGroup1_c(),this._ChallengeItemComponent_LocaLabel2_i()];
               if(_loc3_)
               {
               }
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
               }
               addr75:
               _loc1_.document = this;
               §§goto(addr78);
            }
            _loc1_.mxmlContent = [this._ChallengeItemComponent_BriskImageDynaLib1_c(),this._ChallengeItemComponent_BriskImageDynaLib2_c(),this._ChallengeItemComponent_BriskImageDynaLib3_c()];
            if(_loc2_)
            {
            }
            addr78:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr75);
            }
         }
         §§goto(addr75);
      }
      
      private function _ChallengeItemComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "bluemarker_small_left";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr91);
            }
         }
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "bluemarker_small_right";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = 4;
               if(_loc2_)
               {
               }
               §§goto(addr104);
            }
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "challengeTypeLabel";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.id = "challengeTypeLabel";
               if(_loc2_)
               {
               }
               addr77:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr94:
                  this.challengeTypeLabel = _loc1_;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr77);
            }
            addr104:
            BindingManager.executeBindings(this,"challengeTypeLabel",this.challengeTypeLabel);
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _ChallengeItemComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr108);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.paddingTop = 2;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.mxmlContent = [this._ChallengeItemComponent_Group2_i(),this._ChallengeItemComponent_Group3_i()];
         if(_loc3_)
         {
            _loc1_.id = "goodGroup";
            if(_loc3_)
            {
            }
            §§goto(addr98);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr81:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr98:
                  this.goodGroup = _loc1_;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr108);
                  }
               }
               §§goto(addr108);
            }
            addr108:
            BindingManager.executeBindings(this,"goodGroup",this.goodGroup);
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _ChallengeItemComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.visible = false;
            if(!_loc3_)
            {
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ChallengeItemComponent_BriskImageDynaLib4_i(),this._ChallengeItemComponent_BriskImageDynaLib5_i()];
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr75);
               }
               addr65:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr75);
                  }
                  addr75:
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr102);
               }
            }
            this.slot1Group = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               addr102:
               BindingManager.executeBindings(this,"slot1Group",this.slot1Group);
               return _loc1_;
            }
            §§goto(addr75);
         }
         _loc1_.id = "slot1Group";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr65);
         }
         §§goto(addr75);
      }
      
      private function _ChallengeItemComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
            }
            §§goto(addr90);
         }
         _loc1_.dynaBmpSourceName = "citysquare_good_free";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "slot1bg";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               this.slot1bg = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"slot1bg",this.slot1bg);
         addr90:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "slot1item";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr68);
               }
               addr63:
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr68);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
            }
            §§goto(addr68);
         }
         BindingManager.executeBindings(this,"slot1item",this.slot1item);
         addr68:
         this.slot1item = _loc1_;
         if(_loc2_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
               }
               §§goto(addr93);
            }
            addr87:
            BindingManager.executeBindings(this,"slot2Group",this.slot2Group);
            §§goto(addr93);
         }
         _loc1_.mxmlContent = [this._ChallengeItemComponent_BriskImageDynaLib6_i(),this._ChallengeItemComponent_BriskImageDynaLib7_i()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.id = "slot2Group";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr93);
                  }
               }
               this.slot2Group = _loc1_;
               if(_loc2_)
               {
               }
               addr93:
               return _loc1_;
            }
         }
         §§goto(addr87);
      }
      
      private function _ChallengeItemComponent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "citysquare_good_free";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "slot2bg";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                        addr88:
                        BindingManager.executeBindings(this,"slot2bg",this.slot2bg);
                     }
                  }
                  §§goto(addr94);
               }
            }
            _loc1_.document = this;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr94);
         }
         this.slot2bg = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr88);
         }
         addr94:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "slot2item";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr95);
               }
               this.slot2item = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr95);
            }
         }
         BindingManager.executeBindings(this,"slot2item",this.slot2item);
         addr95:
         return _loc1_;
      }
      
      private function _ChallengeItemComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.maxWidth = 180;
            if(_loc3_)
            {
               _loc1_.width = 145;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.useSmallSkin = true;
                  if(!_loc2_)
                  {
                     _loc1_.showSparkle = true;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.focusEnabled = false;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.tabFocusEnabled = false;
                     if(_loc3_)
                     {
                        _loc1_.id = "rewardPreviewButton";
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr94:
                        _loc1_.document = this;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                  }
                  addr104:
                  this.rewardPreviewButton = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr115);
            }
            BindingManager.executeBindings(this,"rewardPreviewButton",this.rewardPreviewButton);
            §§goto(addr115);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr94);
            }
            addr115:
            return _loc1_;
         }
         §§goto(addr104);
      }
      
      public function ___ChallengeItemComponent_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.onCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get allGroup() : VGroup
      {
         return this._1776052574allGroup;
      }
      
      public function set allGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1776052574allGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1776052574allGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"allGroup",_loc2_,param1));
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeLabel() : LocaLabel
      {
         return this._585062481challengeLabel;
      }
      
      public function set challengeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._585062481challengeLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._585062481challengeLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeTypeLabel() : LocaLabel
      {
         return this._1171630409challengeTypeLabel;
      }
      
      public function set challengeTypeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1171630409challengeTypeLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1171630409challengeTypeLabel = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeTypeLabel",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodGroup() : HGroup
      {
         return this._1354855362goodGroup;
      }
      
      public function set goodGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1354855362goodGroup;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1354855362goodGroup = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardPreviewButton() : MultistateButton
      {
         return this._2124921301rewardPreviewButton;
      }
      
      public function set rewardPreviewButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2124921301rewardPreviewButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._2124921301rewardPreviewButton = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardPreviewButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get slot1Group() : Group
      {
         return this._1534234548slot1Group;
      }
      
      public function set slot1Group(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1534234548slot1Group;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot1Group",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1534234548slot1Group = param1;
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get slot1bg() : BriskImageDynaLib
      {
         return this._2113293960slot1bg;
      }
      
      public function set slot1bg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2113293960slot1bg;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot1bg",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._2113293960slot1bg = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot1item() : BriskImageDynaLib
      {
         return this._644259718slot1item;
      }
      
      public function set slot1item(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._644259718slot1item;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._644259718slot1item = param1;
                  if(!(_loc4_ && _loc3_))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot1item",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot2Group() : Group
      {
         return this._1505605397slot2Group;
      }
      
      public function set slot2Group(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1505605397slot2Group;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1505605397slot2Group = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot2Group",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get slot2bg() : BriskImageDynaLib
      {
         return this._2113292999slot2bg;
      }
      
      public function set slot2bg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2113292999slot2bg;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2113292999slot2bg = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot2bg",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot2item() : BriskImageDynaLib
      {
         return this._645183239slot2item;
      }
      
      public function set slot2item(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._645183239slot2item;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._645183239slot2item = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot2item",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
   }
}

