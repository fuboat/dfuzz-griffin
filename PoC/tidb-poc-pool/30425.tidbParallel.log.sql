WITH 
jennifer_0 AS (select  
    (select student_id3 from students)
       as c0, 
    ref_7.student_id3 as c1, 
    ref_6.xxxxxxxx as c2, 
    subq_0.c3 as c3, 
    ref_9.student_id3 as c4, 
    VALUES
-- 1830354908
(
      ref_8.student_id2) as c5, 
    subq_0.c1 as c6, 
    (select ttt from students3)
       as c7, 
    asin
-- 2074087711
(
      ref_6.xxxxxxxx) as c8, 
    subq_0.c3 as c9, 
    ref_7.student_id2 as c10, 
    case when (ref_6.xxxxxxxx >=
-- 7937732
 ref_6.xxxxxxxx) 
        and (ref_6.xxxxxxxx &
-- 281844238
 subq_0.c0) then subq_1.c0 else subq_1.c0 end
       as c11, 
    nullif(subq_0.c4,
      ref_6.ttt) as c12, 
    UUID_TO_BIN
-- 1569856258
(
      ref_6.ttt,
      ref_6.xxxxxxxx) as c13, 
    subq_1.c0 as c14, 
    ref_6.student_id4 as c15, 
    ref_8.student_id2 as c16, 
    case when subq_0.c1 AND
-- 335322394
 (select student_id from students)
           then ref_8.student_id2 else ref_8.student_id2 end
       as c17, 
    ref_6.student_id4 as c18
  from 
    (select  
            ref_0.ttt as c0, 
            ref_0.ttt as c1, 
            ref_0.student_id4 as c2, 
            ref_0.student_id4 as c3, 
            ref_0.ttt as c4
          from 
            students3 as ref_0
          where (1<>1)) as subq_0
      right join (select  
              ref_1.student_id2 as c0
            from 
              students as ref_1
                  inner join students as ref_2
                  on (EXISTS (
                      select  
                          ref_3.student_id as c0, 
                          ref_3.student_id3 as c1, 
                          ref_1.student_id3 as c2, 
                          84 as c3, 
                          ref_1.student_id as c4, 
                          ref_1.student_id3 as c5, 
                          ref_2.student_id as c6, 
                          ref_2.student_id3 as c7, 
                          ref_3.student_id as c8, 
                          ref_2.student_id3 as c9, 
                          (select ttt from students3)
                             as c10, 
                          ref_2.student_id3 as c11, 
                          ref_3.student_id as c12
                        from 
                          students as ref_3
                        where (1=1)))
                inner join students3 as ref_4
                on (EXISTS (
                    select  
                        ref_1.student_id3 as c0, 
                        ref_1.student_id as c1, 
                        ref_4.ttt as c2
                      from 
                        students3 as ref_5
                      where (select ttt from students3)
                           !=
-- 990784207
 ref_5.xxxxxxxx))
            where ref_4.xxxxxxxx OR
-- 212993805
 ref_4.ttt) as subq_1
        right join students3 as ref_6
          inner join students as ref_7
              inner join students as ref_8
              on (((null <
-- 213576803
 null) 
                    or (ref_8.student_id2 <
-- 2060563645
 (select ttt from students3)
                        )) 
                  or (((1=1)) 
                    or ((select ttt from students3)
                         AND
-- 335322394
 ref_8.student_id)))
            inner join students as ref_9
            on (ref_7.student_id = ref_9.student_id )
          on (ref_6.xxxxxxxx AND
-- 1563731245
 ref_9.student_id3)
        on (subq_1.c0 = ref_9.student_id )
      on ((ref_6.xxxxxxxx is not NULL) 
          and ((1=1)))
  where subq_0.c4 !=
-- 990784207
 ref_6.xxxxxxxx)
select  
    ref_15.c15 as c0, 
    ref_13.student_id2 as c1, 
    82 as c2, 
    ref_12.student_id4 as c3, 
    subq_2.c9 as c4, 
    (select ttt from students3)
       as c5, 
    ref_13.student_id as c6, 
    ref_17.student_id4 as c7, 
    case when subq_2.c4 OR
-- 1287483036
 ref_15.c10 then ref_17.ttt else ref_17.ttt end
       as c8, 
    ref_14.ttt as c9, 
    ref_14.student_id4 as c10
  from 
    (select  
                ref_10.c13 as c0, 
                ref_10.c0 as c1, 
                ref_10.c15 as c2, 
                ref_10.c12 as c3, 
                ref_10.c0 as c4, 
                ref_10.c14 as c5, 
                ref_10.c3 as c6, 
                ref_10.c16 as c7, 
                (select student_id3 from students)
                   as c8, 
                ref_10.c6 as c9, 
                ref_10.c1 as c10, 
                ref_10.c4 as c11, 
                ref_10.c16 as c12, 
                ref_10.c17 as c13, 
                ref_10.c12 as c14, 
                ref_10.c4 as c15, 
                ref_10.c7 as c16, 
                ref_10.c5 as c17
              from 
                jennifer_0 as ref_10
              where EXISTS (
                select  
                    ref_10.c9 as c0, 
                    ref_10.c8 as c1, 
                    ref_10.c5 as c2, 
                    ref_11.student_id3 as c3, 
                    ref_10.c9 as c4, 
                    ref_10.c5 as c5
                  from 
                    students as ref_11
                  where ref_10.c8 OR
-- 1336573917
 ref_10.c17)) as subq_2
          inner join students3 as ref_12
          on (ref_12.xxxxxxxx !=
-- 369618236
 subq_2.c13)
        right join students as ref_13
        on (subq_2.c17 <>
-- 417672071
 (select student_id4 from students3)
              )
      right join students3 as ref_14
          right join jennifer_0 as ref_15
            inner join students as ref_16
            on (ref_15.c12 /
-- 670406819
 ref_16.student_id)
          on (((1=1)) 
              or ((1<>1)))
        left join students3 as ref_17
        on (ref_15.c7 |
-- 1660641217
 ref_15.c16)
      on (ref_12.ttt &
-- 1133126168
 subq_2.c4)
  where (ref_17.xxxxxxxx OR
-- 527281209
 LCASE
-- 347310636
(
        ref_15.c5)) 
    or ((1=1))
