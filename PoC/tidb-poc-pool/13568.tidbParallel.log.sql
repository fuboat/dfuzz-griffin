select  
  83 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_2.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  case when subq_0.c0 LIKE
-- 1497503432
 subq_0.c1 then nullif(subq_0.c0,
      subq_0.c0) else nullif(subq_0.c0,
      subq_0.c0) end
     as c7
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
            right join students3 as ref_1
            on (ref_0.xxxxxxxx LIKE
-- 1009415262
 ref_1.xxxxxxxx)
        where coalesce(ref_0.ttt,
            (select ttt from students3)
              ) AND
-- 972776057
 ref_0.xxxxxxxx) as subq_0
    left join (select  
          subq_1.c2 as c0, 
          subq_1.c3 as c1, 
          40 as c2
        from 
          (select  
                ref_2.student_id2 as c0, 
                ref_2.student_id3 as c1, 
                ref_2.student_id as c2, 
                ref_2.student_id2 as c3
              from 
                students as ref_2
              where ((select ttt from students3)
                     *
-- 2013380722
 null) 
                and (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_2.student_id3 as c1, 
                      ref_3.student_id3 as c2, 
                      ref_3.student_id2 as c3, 
                      ref_2.student_id2 as c4, 
                      ref_3.student_id3 as c5
                    from 
                      students as ref_3
                    where (1<>1)))) as subq_1
        where (select ttt from students3)
             &
-- 1297089074
 subq_1.c2) as subq_2
    on (subq_0.c1 = subq_2.c0 )
where (subq_0.c0 MOD
-- 1468261781
 nullif(case when subq_0.c0 |
-- 940207393
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when ((select xxxxxxxx from students3)
               MOD
-- 284341223
 subq_0.c0) 
          or (subq_2.c2 &&
-- 993082576
 subq_0.c0) then JSON_MERGE_PATCH
-- 1705477800
(
          null,
          subq_2.c0) else JSON_MERGE_PATCH
-- 1705477800
(
          null,
          subq_2.c0) end
        )) 
  or (case when (1=1) then coalesce(VALUES
-- 799617071
(
          subq_0.c0),
        (select xxxxxxxx from students3)
          ) else coalesce(VALUES
-- 799617071
(
          subq_0.c0),
        (select xxxxxxxx from students3)
          ) end
       <=
-- 663201079
 subq_0.c0)