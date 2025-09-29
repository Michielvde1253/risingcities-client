package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigMasteryChallengeDTO
   {
      private var _id:Number;
      
      private var _targetProgress:int;
      
      private var _locaID:String;
      
      private var _nextChallenge:ConfigMasteryChallengeDTO;
      
      private var _bonusID:Number;
      
      private var _instantFinishCosts:int;
      
      public function ConfigMasteryChallengeDTO(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super();
            if(!(_loc2_ && Boolean(param1)))
            {
               this._id = param1.id;
               if(_loc3_)
               {
                  this._targetProgress = param1.t;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr80);
               }
            }
            addr62:
            this._nextChallenge = new ConfigMasteryChallengeDTO(param1.n);
            if(_loc3_)
            {
               addr70:
               this._bonusID = param1.b;
               if(_loc2_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr76);
         }
         this._locaID = param1.l;
         if(!_loc2_)
         {
            if(param1.n)
            {
               if(_loc2_)
               {
               }
               addr76:
               this._instantFinishCosts = param1.ic;
               addr80:
               return;
            }
            §§goto(addr70);
         }
         §§goto(addr62);
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function set id(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._id = param1;
         }
      }
      
      public function get targetProgress() : int
      {
         return this._targetProgress;
      }
      
      public function get locaID() : String
      {
         return this._locaID;
      }
      
      public function get nextChallenge() : ConfigMasteryChallengeDTO
      {
         return this._nextChallenge;
      }
      
      public function get bonusID() : Number
      {
         return this._bonusID;
      }
      
      public function set bonusID(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._bonusID = param1;
         }
      }
      
      public function get challengeValue() : int
      {
         return this._instantFinishCosts;
      }
   }
}

