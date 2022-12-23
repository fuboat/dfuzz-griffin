select  
  subq_1.c0 as c0, 
  (select student_id from students)
     as c1, 
  case when subq_0.c3 <>
-- 808681861
 subq_0.c8 then subq_1.c0 else subq_1.c0 end
     as c2, 
  case when (subq_1.c0 OR
-- 1223650303
 case when subq_1.c0 is NULL then subq_0.c8 else subq_0.c8 end
          ) 
      or (EXISTS (
        select  
            subq_1.c0 as c0, 
            ref_6.xxxxxxxx as c1, 
            ref_7.student_id3 as c2, 
            subq_1.c0 as c3, 
            ref_6.student_id4 as c4, 
            subq_0.c0 as c5, 
            70 as c6
          from 
            students3 as ref_6
              inner join students as ref_7
              on (ref_6.student_id4 = ref_7.student_id )
          where ref_6.xxxxxxxx /
-- 1053713271
 34)) then subq_1.c0 else subq_1.c0 end
     as c3, 
  subq_0.c1 as c4
from 
  (select  
          ref_0.ttt as c0, 
          ref_2.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_1.student_id2 as c3, 
          ref_2.ttt as c4, 
          ref_2.ttt as c5, 
          ref_0.ttt as c6, 
          ref_1.student_id2 as c7, 
          nullif(ref_0.xxxxxxxx,
            ref_2.xxxxxxxx) as c8, 
          ref_2.ttt as c9, 
          ref_0.ttt as c10, 
          ref_2.ttt as c11, 
          JSON_MERGE_PATCH
-- 330505954
(
            ref_2.ttt,
            ref_0.student_id4) as c12
        from 
          students3 as ref_0
              inner join students as ref_1
              on ((1<>1))
            right join students3 as ref_2
            on ((1<>1))
        where (ref_0.xxxxxxxx is not NULL) 
          or (ref_0.xxxxxxxx <
-- 1117830110
 ref_2.xxxxxxxx)) as subq_0
    left join (select  
          (select ttt from students3)
             as c0
        from 
          students as ref_3
              right join students3 as ref_4
              on ((ref_4.ttt is not NULL) 
                  and (ref_3.student_id3 is NULL))
            right join students as ref_5
            on (ref_4.xxxxxxxx AND
-- 661625290
 ref_4.student_id4)
        where 44 ^
-- 1915991275
 ref_4.xxxxxxxx) as subq_1
    on (((subq_1.c0 is not NULL) 
          or (subq_1.c0 is NULL)) 
        or ((null LIKE
-- 1031625998
 subq_0.c4) 
          or (((subq_0.c0 >
-- 1832237385
 subq_0.c3) 
              and (((1<>1)) 
                and (subq_0.c8 |
-- 481651341
 subq_0.c2))) 
            and (78 is NULL))))
where (subq_0.c3 >
-- 2093655353
 subq_0.c2) 
  or ((subq_1.c0 is not NULL) 
    or (subq_0.c4 &&
-- 2115172467
 VALUES
-- 1774706704
(
        subq_0.c2)))