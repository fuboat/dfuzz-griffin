select  
  subq_1.c0 as c0, 
  nullif(ref_7.student_id3,
    ref_5.student_id4) as c1, 
  subq_2.c10 as c2, 
  (select student_id3 from students)
     as c3, 
  subq_2.c6 as c4, 
  subq_0.c0 as c5
from 
  (select  
          ref_2.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_2.student_id3 as c2
        from 
          students as ref_0
            inner join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id3 = ref_2.student_id )
            on ((select ttt from students3)
                   XOR
-- 197854369
 ref_1.student_id3)
        where case when (select xxxxxxxx from students3)
                 <
-- 1199889327
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             ||
-- 556655069
 null) as subq_0
    inner join (select  
            ref_3.ttt as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.xxxxxxxx as c2
          from 
            students3 as ref_3
          where ref_3.xxxxxxxx |
-- 938613851
 ref_3.student_id4) as subq_1
      left join students3 as ref_4
            right join students3 as ref_5
            on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
          inner join (select  
                ref_6.student_id as c0, 
                ref_6.student_id3 as c1, 
                ref_6.student_id2 as c2, 
                ref_6.student_id2 as c3, 
                ref_6.student_id as c4, 
                ref_6.student_id as c5, 
                ref_6.student_id as c6, 
                ref_6.student_id2 as c7, 
                ref_6.student_id as c8, 
                ref_6.student_id2 as c9, 
                ref_6.student_id2 as c10
              from 
                students as ref_6
              where (ref_6.student_id3 &
-- 734899758
 ref_6.student_id3) 
                and ((1<>1))) as subq_2
          on ((((ref_5.student_id4 is NULL) 
                  or (ref_5.student_id4 /
-- 964406865
 subq_2.c4)) 
                or ((1<>1))) 
              or ((1=1)))
        inner join students as ref_7
              inner join students as ref_8
              on (EXISTS (
                  select  
                      ref_8.student_id as c0, 
                      ref_8.student_id2 as c1
                    from 
                      students as ref_9
                    where ((((1=1)) 
                          or (ref_9.student_id &&
-- 493282174
 null)) 
                        and ((1<>1))) 
                      or (null =
-- 377343408
 null)))
            right join students as ref_10
            on (ref_8.student_id %
-- 1934946106
 null)
          right join students3 as ref_11
              inner join students3 as ref_12
              on ((ref_12.student_id4 is NULL) 
                  or (ref_11.xxxxxxxx <=
-- 1329044020
 ref_12.ttt))
            inner join students3 as ref_13
                right join students3 as ref_14
                on (ref_13.xxxxxxxx AND
-- 532934577
 ref_13.ttt)
              inner join students as ref_15
              on (ref_13.xxxxxxxx LIKE
-- 1712378612
 ref_13.xxxxxxxx)
            on (ref_12.student_id4 = ref_14.student_id4 )
          on (ref_12.student_id4 ||
-- 1667961344
 ref_15.student_id)
        on (ref_5.xxxxxxxx is NULL)
      on (ref_11.ttt &
-- 1779165525
 coalesce(ref_12.student_id4,
            ref_7.student_id2))
    on (VALUES
-- 1543216584
(
          ref_11.student_id4) MOD
-- 1784155733
 ref_15.student_id3)
where ((EXISTS (
      select  
          ref_13.student_id4 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_7.student_id as c2, 
          ref_4.ttt as c3, 
          ref_15.student_id2 as c4, 
          subq_1.c2 as c5, 
          ref_7.student_id3 as c6, 
          ref_7.student_id3 as c7
        from 
          students as ref_16
        where (ref_13.xxxxxxxx =
-- 940094764
 ref_4.student_id4) 
          or ((ref_13.ttt ^
-- 356529569
 ref_14.xxxxxxxx) 
            and (subq_2.c2 ||
-- 1941243762
 subq_1.c2)))) 
    and (ref_5.ttt !=
-- 449631209
 CHARACTER_LENGTH
-- 537005616
(
        ref_14.student_id4))) 
  or (subq_2.c1 ^
-- 1628048919
 subq_2.c1)