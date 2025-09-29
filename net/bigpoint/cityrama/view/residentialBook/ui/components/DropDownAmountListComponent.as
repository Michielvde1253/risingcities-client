package net.bigpoint.cityrama.view.residentialBook.ui.components
{
   import net.bigpoint.cityrama.model.detailViews.vo.DropDownAmountListItemVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import spark.components.DropDownList;
   import spark.events.IndexChangeEvent;
   
   public class DropDownAmountListComponent extends DropDownList
   {
      public static const DROPDOWN_INDEX_CHANGED:String = "DROPDOWN_INDEX_CHANGED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         DROPDOWN_INDEX_CHANGED = "DROPDOWN_INDEX_CHANGED";
         if(!_loc1_)
         {
            _skinParts = {
               "dropDown":false,
               "dataGroup":false,
               "amountLabel":true,
               "dropIndicator":false,
               "labelDisplay":false,
               "scroller":false,
               "openButton":true
            };
         }
      }
      
      public var amountLabel:LocaLabel;
      
      private var _userSelectedIndex:int;
      
      private var _labelAdded:Boolean;
      
      public function DropDownAmountListComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.addEventListener(IndexChangeEvent.CHANGE,this.handleIndexChange);
            if(_loc2_)
            {
            }
            §§goto(addr30);
         }
         super();
         addr30:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(Boolean(dataProvider));
            if(_loc2_)
            {
               §§goto(addr49);
            }
            §§pop();
            if(_loc2_ || _loc1_)
            {
               §§push(this._labelAdded);
               if(_loc2_)
               {
                  §§goto(addr48);
               }
            }
            §§goto(addr49);
         }
         selectedIndex = this._userSelectedIndex;
         if(!(_loc1_ && _loc2_))
         {
            this.handleIndexChange(null);
            if(!(_loc1_ && _loc1_))
            {
               addr49:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
                  addr48:
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     if(selectedIndex == -1)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr92);
               }
               super.commitProperties();
               §§goto(addr92);
            }
         }
         addr92:
      }
      
      private function handleIndexChange(param1:IndexChangeEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:DropDownList = this;
         var _loc3_:DropDownAmountListItemVo = _loc2_.dataProvider.getItemAt(_loc2_.selectedIndex) as DropDownAmountListItemVo;
         if(!_loc5_)
         {
            §§push(this.amountLabel);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§push(§§pop());
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  addr55:
                  if(§§pop())
                  {
                     §§goto(addr104);
                  }
                  this._userSelectedIndex = selectedIndex;
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§goto(addr89);
                  }
               }
               §§pop();
               if(_loc4_)
               {
                  §§goto(addr55);
                  §§push(Boolean(_loc3_));
               }
               §§goto(addr89);
            }
            §§pop().text = LocaUtils.getThousendSeperatedNumber(_loc3_.categoryAmount);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§goto(addr55);
            }
            addr89:
            if(param1)
            {
               if(_loc5_)
               {
               }
            }
            §§goto(addr104);
         }
         dispatchEvent(new IndexChangeEvent(DROPDOWN_INDEX_CHANGED,true,true,param1.oldIndex,this._userSelectedIndex));
         addr104:
         if(_loc4_)
         {
            §§push(this.amountLabel);
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super.partAdded(param1,param2);
            if(_loc3_ || Boolean(param2))
            {
            }
            §§goto(addr49);
         }
         if(param2 == this.amountLabel)
         {
            if(_loc3_ || _loc3_)
            {
               this._labelAdded = true;
               if(_loc3_)
               {
                  §§goto(addr49);
               }
            }
         }
         addr49:
         invalidateProperties();
      }
   }
}

