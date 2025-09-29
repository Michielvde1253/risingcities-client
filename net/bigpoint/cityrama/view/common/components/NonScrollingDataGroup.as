package net.bigpoint.cityrama.view.common.components
{
   import mx.collections.IList;
   import mx.events.CollectionEvent;
   import spark.components.DataGroup;
   
   public class NonScrollingDataGroup extends DataGroup
   {
      private var _dataProviderChanged:Boolean;
      
      private var _lastScrollPositionH:Number = 0;
      
      private var _lastScrollPositionV:Number = 0;
      
      public function NonScrollingDataGroup()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function set dataProvider(param1:IList) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(dataProvider == null);
            if(!_loc2_)
            {
               §§push(!§§pop());
               if(!(_loc2_ && Boolean(param1)))
               {
                  addr64:
                  if(§§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                     addr63:
                     §§push(!§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        dataProvider.removeEventListener(CollectionEvent.COLLECTION_CHANGE,this.onDataProviderChanged);
                        if(_loc3_)
                        {
                        }
                        addr92:
                        if(param1 != null)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr103);
                  }
                  super.dataProvider = param1;
                  if(!_loc2_)
                  {
                     §§goto(addr92);
                  }
               }
            }
            §§pop();
            if(!(_loc2_ && Boolean(param1)))
            {
               §§push(param1 == dataProvider);
               if(!_loc2_)
               {
                  §§goto(addr63);
               }
               §§goto(addr64);
            }
            §§goto(addr92);
         }
         param1.addEventListener(CollectionEvent.COLLECTION_CHANGE,this.onDataProviderChanged);
         addr103:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(this._lastScrollPositionH);
         if(!(_loc3_ && _loc2_))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(this._lastScrollPositionV);
         if(!_loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc4_ || Boolean(this))
         {
            super.commitProperties();
            if(!(_loc3_ && _loc2_))
            {
               if(this._dataProviderChanged)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr74);
         }
         this.verticalScrollPosition = _loc2_;
         if(!_loc3_)
         {
            this.horizontalScrollPosition = _loc1_;
         }
         addr74:
      }
      
      private function onDataProviderChanged(param1:CollectionEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._dataProviderChanged = true;
            if(_loc3_)
            {
            }
            §§goto(addr23);
         }
         invalidateProperties();
         addr23:
      }
      
      override public function set verticalScrollPosition(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.verticalScrollPosition = param1;
            if(_loc3_)
            {
            }
            §§goto(addr24);
         }
         this._lastScrollPositionV = param1;
         addr24:
      }
      
      override public function set horizontalScrollPosition(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.horizontalScrollPosition = param1;
            if(!_loc2_)
            {
               this._lastScrollPositionH = param1;
            }
         }
      }
   }
}

