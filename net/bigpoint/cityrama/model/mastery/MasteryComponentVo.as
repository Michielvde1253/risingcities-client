package net.bigpoint.cityrama.model.mastery
{
   public class MasteryComponentVo
   {
      private var _masteryLocked:Boolean;
      
      private var _masteryUnlockLevel:int;
      
      private var _currentMasteryIndex:uint;
      
      private var _amountRC:Number;
      
      private var _instantFinishPrice:int;
      
      private var _challenges:Vector.<MasteryChallengeVo>;
      
      public function MasteryComponentVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      public function get masteryLocked() : Boolean
      {
         return this._masteryLocked;
      }
      
      public function set masteryLocked(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._masteryLocked = param1;
         }
      }
      
      public function get masteryUnlockLevel() : int
      {
         return this._masteryUnlockLevel;
      }
      
      public function set masteryUnlockLevel(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._masteryUnlockLevel = param1;
         }
      }
      
      public function get currentMasteryIndex() : uint
      {
         return this._currentMasteryIndex;
      }
      
      public function set currentMasteryIndex(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._currentMasteryIndex = param1;
         }
      }
      
      public function get amountRC() : Number
      {
         return this._amountRC;
      }
      
      public function set amountRC(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._amountRC = param1;
         }
      }
      
      public function get challenges() : Vector.<MasteryChallengeVo>
      {
         return this._challenges;
      }
      
      public function set challenges(param1:Vector.<MasteryChallengeVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._challenges = param1;
         }
      }
      
      public function get instantFinishPrice() : int
      {
         return this._instantFinishPrice;
      }
      
      public function set instantFinishPrice(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._instantFinishPrice = param1;
         }
      }
      
      public function get readyToCollect() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(Boolean(this._challenges));
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               addr62:
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     addr77:
                     §§push(this._challenges[this.currentMasteryIndex].currentProgress >= this._challenges[this.currentMasteryIndex].targetProgress);
                     if(!(_loc2_ && _loc1_))
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr99);
               }
               addr99:
               return §§pop();
               §§push(false);
            }
            §§pop();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr77);
         }
         §§push(this.currentMasteryIndex < this._challenges.length);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr62);
         }
         §§goto(addr99);
      }
      
      public function get currentProgress() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(Boolean(this._challenges));
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§pop();
                     §§goto(addr68);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc1_ && Boolean(this))
               {
               }
            }
            addr68:
            if(_loc2_)
            {
               §§push(this.currentMasteryIndex < this._challenges.length);
            }
            return 0;
         }
         return this._challenges[this.currentMasteryIndex].currentProgress;
      }
      
      public function get targetProgress() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(Boolean(this._challenges));
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr58:
               if(§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                     return this._challenges[this.currentMasteryIndex].targetProgress;
                  }
               }
            }
            §§pop();
            if(_loc2_ || _loc1_)
            {
               §§goto(addr58);
               §§push(this.currentMasteryIndex < this._challenges.length);
            }
         }
         return 0;
      }
   }
}

