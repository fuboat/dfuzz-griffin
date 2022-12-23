WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_3.xxxxxxxx as c0, 
          ref_2.student_id4 as c1
        from 
          students3 as ref_0
            right join students as ref_1
                right join students3 as ref_2
                on ((ref_2.ttt OR
-- 1708302647
 ref_1.student_id2) 
                    and ((((ref_2.xxxxxxxx >
-- 1858721860
 ref_2.ttt) 
                          or (ref_2.xxxxxxxx >=
-- 501772890
 ref_2.ttt)) 
                        or (ref_2.xxxxxxxx =
-- 711645630
 ref_1.student_id3)) 
                      or (ref_2.ttt ||
-- 845563291
 ref_1.student_id)))
              right join students3 as ref_3
              on (ref_3.ttt /
-- 1476153275
 ref_3.xxxxxxxx)
            on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
        where case when (ref_0.student_id4 <=
-- 1473442062
 ref_2.xxxxxxxx) 
              or (EXISTS (
                select  
                    (select xxxxxxxx from students3)
                       as c0, 
                    ref_2.student_id4 as c1, 
                    (select student_id4 from students3)
                       as c2, 
                    ref_1.student_id3 as c3
                  from 
                    students3 as ref_4
                  where ref_4.xxxxxxxx <
-- 740759355
 ref_0.ttt)) then ref_3.student_id4 else ref_3.student_id4 end
             =
-- 555996658
 ref_2.xxxxxxxx) as subq_0
  where subq_0.c1 =
-- 719346228
 case when subq_0.c1 &
-- 945117276
 VALUES
-- 925357509
(
          subq_0.c1) then subq_0.c1 else subq_0.c1 end
      ), 

jennifer_1 AS (select  
    case when (select student_id from students)
           AND
-- 496060028
 null then subq_1.c0 else subq_1.c0 end
       as c0, 
    case when subq_1.c0 ||
-- 74552805
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
       as c1
  from 
    (select  
          ref_5.student_id4 as c0, 
          (select ttt from students3)
             as c1
        from 
          students3 as ref_5
            right join students as ref_6
            on (ref_5.xxxxxxxx <
-- 1529195746
 ref_5.xxxxxxxx)
        where ref_5.xxxxxxxx <>
-- 1823089412
 ref_5.student_id4) as subq_1
  where (((1=1)) 
      or ((subq_1.c1 is NULL) 
        and (EXISTS (
          select  
              ref_7.xxxxxxxx as c0
            from 
              students3 as ref_7
            where subq_1.c1 !=
-- 596516649
 ref_7.xxxxxxxx)))) 
    or (case when ((subq_1.c0 is not NULL) 
            and (subq_1.c0 ^
-- 427355115
 null)) 
          and (subq_1.c1 XOR
-- 159473059
 null) then subq_1.c1 else subq_1.c1 end
         <=
-- 745425661
 subq_1.c0)), 

jennifer_2 AS (select  
    (select student_id4 from students3)
       as c0, 
    (select student_id from students)
       as c1
  from 
    (select  
              ref_8.ttt as c0, 
              ref_8.xxxxxxxx as c1, 
              ref_8.student_id4 as c2, 
              ref_8.ttt as c3, 
              ref_8.xxxxxxxx as c4, 
              ref_8.student_id4 as c5, 
              ref_8.xxxxxxxx as c6, 
              ref_8.ttt as c7
            from 
              students3 as ref_8
            where (1<>1)) as subq_2
        left join students3 as ref_9
        on ((1<>1))
      inner join (select  
            ref_10.student_id4 as c0, 
            ref_10.xxxxxxxx as c1, 
            ref_10.student_id4 as c2, 
            ref_10.xxxxxxxx as c3, 
            ref_10.ttt as c4, 
            ref_10.ttt as c5
          from 
            students3 as ref_10
          where EXISTS (
            select  
                ref_11.ttt as c0
              from 
                students3 as ref_11
                  right join students as ref_12
                  on (ref_11.ttt ||
-- 1965421244
 ref_10.ttt)
              where (1<>1))) as subq_3
      on (subq_3.c1 LIKE
-- 12260289
 subq_3.c4)
  where ref_9.ttt >=
-- 648031326
 subq_3.c4)
select  
    AES_DECRYPT
-- 1289547084
(
      coalesce(coalesce((select xxxxxxxx from students3)
            ,
          case when ref_13.c0 is NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ),
        CONCAT_WS
-- 2081362124
(
          (select ttt from students3)
            ,
          null)),
      case when (select xxxxxxxx from students3)
             ^
-- 1280631491
 null then coalesce(null,
          null) else coalesce(null,
          null) end
        ) as c0, 
    ref_13.c0 as c1, 
    ref_13.c0 as c2
  from 
    jennifer_0 as ref_13
  where EXISTS (
    select  
        ref_15.c0 as c0, 
        ref_14.c0 as c1, 
        ref_15.c0 as c2, 
        85 as c3, 
        ref_13.c0 as c4
      from 
        jennifer_0 as ref_14
          right join jennifer_0 as ref_15
          on (ref_14.c0 = ref_15.c0 )
      where (null <=
-- 889023311
 ceiling
-- 802216246
(
            ref_15.c0)) 
        and ((select student_id4 from students3)
             is NULL))
