select  
  15 as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  ADDDATE
-- 1818595156
(
    subq_0.c1,
    coalesce(nullif(case when ((select ttt from students3)
                 <=
-- 1833332123
 subq_0.c2) 
            and ((1<>1)) then null else null end
          ,
        UUID_TO_BIN
-- 557442179
(
          subq_0.c2,
          subq_0.c1)),
      (select ttt from students3)
        )) as c7, 
  (select ttt from students3)
     as c8, 
  coalesce(subq_0.c2,
    TIMEDIFF
-- 1421555102
(
      subq_0.c2,
      subq_0.c1)) as c9, 
  75 as c10, 
  subq_0.c2 as c11, 
  case when subq_0.c1 is NULL then BIN_TO_UUID
-- 1968339335
(
      subq_0.c2,
      coalesce(case when 48 is not NULL then case when (subq_0.c2 LIKE
-- 1497503432
 null) 
              or ((((select ttt from students3)
                       >=
-- 52397399
 subq_0.c1) 
                  or ((select ttt from students3)
                       |
-- 1574367745
 subq_0.c2)) 
                and ((1<>1))) then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when (subq_0.c2 LIKE
-- 1497503432
 null) 
              or ((((select ttt from students3)
                       >=
-- 52397399
 subq_0.c1) 
                  or ((select ttt from students3)
                       |
-- 1574367745
 subq_0.c2)) 
                and ((1<>1))) then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ,
        null)) else BIN_TO_UUID
-- 1968339335
(
      subq_0.c2,
      coalesce(case when 48 is not NULL then case when (subq_0.c2 LIKE
-- 1497503432
 null) 
              or ((((select ttt from students3)
                       >=
-- 52397399
 subq_0.c1) 
                  or ((select ttt from students3)
                       |
-- 1574367745
 subq_0.c2)) 
                and ((1<>1))) then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when (subq_0.c2 LIKE
-- 1497503432
 null) 
              or ((((select ttt from students3)
                       >=
-- 52397399
 subq_0.c1) 
                  or ((select ttt from students3)
                       |
-- 1574367745
 subq_0.c2)) 
                and ((1<>1))) then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ,
        null)) end
     as c12, 
  coalesce(subq_0.c2,
    subq_0.c2) as c13, 
  subq_0.c1 as c14, 
  case when subq_0.c2 XOR
-- 2060658232
 case when (select student_id4 from students3)
             LIKE
-- 328470209
 null then COERCIBILITY
-- 438488270
(
          null) else COERCIBILITY
-- 438488270
(
          null) end
         then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c15, 
  nullif(subq_0.c0,
    case when null =
-- 576316954
 subq_0.c2 then subq_0.c1 else subq_0.c1 end
      ) as c16, 
  subq_0.c0 as c17, 
  subq_0.c2 as c18, 
  subq_0.c0 as c19, 
  subq_0.c0 as c20
from 
  (select  
        ref_5.student_id as c0, 
        ref_5.student_id3 as c1, 
        ref_1.xxxxxxxx as c2
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    ref_1.student_id4 as c1, 
                    ref_2.xxxxxxxx as c2, 
                    88 as c3, 
                    ref_0.xxxxxxxx as c4, 
                    ref_0.ttt as c5, 
                    ref_2.xxxxxxxx as c6, 
                    ref_1.student_id4 as c7, 
                    ref_2.ttt as c8, 
                    ref_0.ttt as c9, 
                    ref_0.xxxxxxxx as c10, 
                    ref_2.ttt as c11, 
                    ref_2.student_id4 as c12, 
                    ref_1.xxxxxxxx as c13, 
                    ref_2.student_id4 as c14, 
                    ref_1.student_id4 as c15, 
                    ref_2.student_id4 as c16
                  from 
                    students3 as ref_2
                  where (EXISTS (
                      select  
                          ref_1.xxxxxxxx as c0, 
                          ref_3.student_id2 as c1, 
                          ref_1.student_id4 as c2, 
                          ref_0.xxxxxxxx as c3, 
                          ref_1.xxxxxxxx as c4, 
                          ref_2.ttt as c5, 
                          ref_1.xxxxxxxx as c6, 
                          ref_3.student_id2 as c7, 
                          ref_1.student_id4 as c8
                        from 
                          students as ref_3
                        where (1<>1))) 
                    and (((ref_1.xxxxxxxx =
-- 1136088669
 ref_0.ttt) 
                        and (ref_2.xxxxxxxx XOR
-- 414588637
 ref_0.xxxxxxxx)) 
                      or (EXISTS (
                        select  
                            ref_2.student_id4 as c0
                          from 
                            students3 as ref_4
                          where ref_1.student_id4 <
-- 1914813106
 (select xxxxxxxx from students3)
                              )))))
          right join students as ref_5
          on (ref_0.xxxxxxxx OR
-- 662156191
 ref_1.ttt)
      where ref_5.student_id2 is not NULL) as subq_0
where subq_0.c0 /
-- 211871107
 case when subq_0.c0 *
-- 1471012792
 subq_0.c0 then VALUES
-- 1158971270
(
      subq_0.c1) else VALUES
-- 1158971270
(
      subq_0.c1) end
    