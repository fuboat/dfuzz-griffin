select case when charindex([ONE PHASE], [XA COMMIT X'786131',X'',1 ONE PHASE]) = 0 then 1 when not (charindex([ONE PHASE], [XA COMMIT X'786131',X'',1 ONE PHASE]) = 0) then 0 end;
